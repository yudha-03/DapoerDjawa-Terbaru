import { Body, Controller, Delete, Get, Param, ParseUUIDPipe, Post, Put, UseGuards } from '@nestjs/common';

import { Roles } from '../../common/decorators/roles.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { CreateBannerDto } from './dto/create-banner.dto';
import { CreatePromoDto } from './dto/create-promo.dto';
import { UpdateBannerDto } from './dto/update-banner.dto';
import { UpdatePromoDto } from './dto/update-promo.dto';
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
  createBanner(@Body() dto: CreateBannerDto) {
    return this.settingsService.createBanner(dto);
  }

  @Put('banners/:id')
  updateBanner(@Param('id', ParseUUIDPipe) id: string, @Body() dto: UpdateBannerDto) {
    return this.settingsService.updateBanner(id, dto);
  }

  @Delete('banners/:id')
  deleteBanner(@Param('id', ParseUUIDPipe) id: string) {
    return this.settingsService.deleteBanner(id);
  }

  @Get('promos')
  getPromos() {
    return this.settingsService.getPromos();
  }

  @Post('promos')
  createPromo(@Body() dto: CreatePromoDto) {
    return this.settingsService.createPromo(dto);
  }

  @Put('promos/:id')
  updatePromo(@Param('id', ParseUUIDPipe) id: string, @Body() dto: UpdatePromoDto) {
    return this.settingsService.updatePromo(id, dto);
  }

  @Delete('promos/:id')
  deletePromo(@Param('id', ParseUUIDPipe) id: string) {
    return this.settingsService.deletePromo(id);
  }
}
