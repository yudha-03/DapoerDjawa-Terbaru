import { Controller, Get, Post, Body, UseGuards } from '@nestjs/common';
import { AnalyticsService } from './analytics.service';
import { AuthGuard } from '../../common/guards/auth.guard';
import { Roles } from '../../common/decorators/roles.decorator';
import { GenerateFpGrowthDto } from './dto/fp-growth.dto';

@Controller('analytics')
@UseGuards(AuthGuard)
@Roles('admin', 'owner')
export class AnalyticsController {
  constructor(private analyticsService: AnalyticsService) {}

  @Get('dashboard')
  async getDashboardStats() {
    return this.analyticsService.getDashboardStats();
  }

  @Post('fp-growth')
  async generateFpGrowthRules(@Body() dto: GenerateFpGrowthDto) {
    return this.analyticsService.generateFpGrowthRules(dto?.minSupport, dto?.minConfidence);
  }
}
