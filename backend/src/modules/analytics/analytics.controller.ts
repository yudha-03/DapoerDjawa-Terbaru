import { Body, Controller, Get, Post, Query, UseGuards } from '@nestjs/common';

import { Roles } from '../../common/decorators/roles.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { AnalyticsService } from './analytics.service';
import { GenerateFpGrowthDto } from './dto/fp-growth.dto';

@Controller('analytics')
export class AnalyticsController {
  constructor(private analyticsService: AnalyticsService) {}

  @Get('recommendations')
  async getRecommendations(@Query('product') productName: string) {
    return this.analyticsService.getRecommendations(productName);
  }

  @Post('recommendations/batch')
  async getBatchRecommendations(@Body() body: { productNames: string[] }) {
    return this.analyticsService.getBatchRecommendations(body.productNames || []);
  }

  @Get('dashboard')
  @UseGuards(AuthGuard)
  @Roles('admin', 'owner')
  async getDashboardStats() {
    return this.analyticsService.getDashboardStats();
  }

  @Post('fp-growth')
  @UseGuards(AuthGuard)
  @Roles('admin', 'owner')
  async generateFpGrowthRules(@Body() dto: GenerateFpGrowthDto) {
    return this.analyticsService.generateFpGrowthRules(dto?.minSupport, dto?.minConfidence);
  }
}
