import { Controller, Get, Post, Body, Query, UseGuards } from '@nestjs/common';
import { AnalyticsService } from './analytics.service';
import { AuthGuard } from '../../common/guards/auth.guard';
import { Roles } from '../../common/decorators/roles.decorator';
import { GenerateFpGrowthDto } from './dto/fp-growth.dto';

@Controller('analytics')
export class AnalyticsController {
  constructor(private analyticsService: AnalyticsService) {}

  // === Endpoint publik (tanpa auth) — untuk rekomendasi produk di halaman detail ===
  @Get('recommendations')
  async getRecommendations(@Query('product') productName: string) {
    return this.analyticsService.getRecommendations(productName);
  }

  // === Endpoint publik — rekomendasi batch untuk halaman cart ===
  @Post('recommendations/batch')
  async getBatchRecommendations(@Body() body: { productNames: string[] }) {
    return this.analyticsService.getBatchRecommendations(body.productNames || []);
  }

  // === Endpoint admin (dengan auth) ===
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
