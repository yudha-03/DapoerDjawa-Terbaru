import { Body, Controller, Delete, Get, Param, Post, Put, UseGuards } from '@nestjs/common';

import { Roles } from '../../common/decorators/roles.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { SettingsService } from './settings.service';

@Controller('settings')
@UseGuards(AuthGuard)
@Roles('admin', 'owner')
export class SettingsController {
  constructor(private readonly settingsService: SettingsService) {}

  @Get('banners')
  getBanners() {
    return this.settingsService.getBanners();
  }

  @Post('banners')
  createBanner(@Body() payload: any) {
    return this.settingsService.createBanner(payload);
  }

  @Put('banners/:id')
  updateBanner(@Param('id') id: string, @Body() payload: any) {
    return this.settingsService.updateBanner(id, payload);
  }

  @Delete('banners/:id')
  deleteBanner(@Param('id') id: string) {
    return this.settingsService.deleteBanner(id);
  }

  @Get('promos')
  getPromos() {
    return this.settingsService.getPromos();
  }

  @Post('promos')
  createPromo(@Body() payload: any) {
    return this.settingsService.createPromo(payload);
  }

  @Put('promos/:id')
  updatePromo(@Param('id') id: string, @Body() payload: any) {
    return this.settingsService.updatePromo(id, payload);
  }

  @Delete('promos/:id')
  deletePromo(@Param('id') id: string) {
    return this.settingsService.deletePromo(id);
  }
}
