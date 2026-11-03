import { Body, Controller, Get, Post, Query, UseGuards } from '@nestjs/common';
import { Throttle } from '@nestjs/throttler';

import { Roles } from '../../common/decorators/roles.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { AnalyticsService } from './analytics.service';
import { BatchRecommendationDto } from './dto/batch-recommendation.dto';
import { GenerateFpGrowthDto } from './dto/fp-growth.dto';
import { RecommendationQueryDto } from './dto/recommendation-query.dto';

@Controller('analytics')
export class AnalyticsController {
  constructor(private analyticsService: AnalyticsService) {}

  // Intentionally public - storefront product pages (RelatedProducts.tsx) and cart
  // (CartBundlingSuggestion.tsx) call these endpoints without user login.
  // Rate-limited to 30/60s per IP to prevent abuse.
  @Get('recommendations')
  @Throttle({ default: { limit: 30, ttl: 60000 } })
  async getRecommendations(@Query() query: RecommendationQueryDto) {
    return this.analyticsService.getRecommendations(query.product);
  }

  // Intentionally public - cart page calls this for batch bundling suggestions.
  @Post('recommendations/batch')
  @Throttle({ default: { limit: 30, ttl: 60000 } })
  async getBatchRecommendations(@Body() dto: BatchRecommendationDto) {
    return this.analyticsService.getBatchRecommendations(dto.productNames || []);
  }

  @Get('dashboard')
  @UseGuards(AuthGuard)
  @Roles('admin', 'owner')
  async getDashboardStats(@Query('timeframe') timeframe?: string) {
    return this.analyticsService.getDashboardStats(timeframe);
  }

  @Post('fp-growth')
  @Throttle({ default: { limit: 3, ttl: 60000 } })
  @UseGuards(AuthGuard)
  @Roles('admin', 'owner')
  async generateFpGrowthRules(@Body() dto: GenerateFpGrowthDto) {
    return this.analyticsService.generateFpGrowthRules(dto?.minSupport, dto?.minConfidence);
  }
}
