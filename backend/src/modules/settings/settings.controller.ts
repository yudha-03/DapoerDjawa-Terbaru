import { Body, Controller, Delete, Get, Param, ParseUUIDPipe, Post, Put, UseGuards } from '@nestjs/common';

import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { Roles } from '../../common/decorators/roles.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { CurrentUserPayload } from '../../types';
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
  createBanner(@Body() dto: CreateBannerDto, @CurrentUser() user: CurrentUserPayload) {
    return this.settingsService.createBanner(dto, user);
  }

  @Put('banners/:id')
  updateBanner(@Param('id', ParseUUIDPipe) id: string, @Body() dto: UpdateBannerDto, @CurrentUser() user: CurrentUserPayload) {
    return this.settingsService.updateBanner(id, dto, user);
  }

  @Delete('banners/:id')
  deleteBanner(@Param('id', ParseUUIDPipe) id: string, @CurrentUser() user: CurrentUserPayload) {
    return this.settingsService.deleteBanner(id, user);
  }

  @Get('promos')
  getPromos() {
    return this.settingsService.getPromos();
  }

  @Post('promos')
  createPromo(@Body() dto: CreatePromoDto, @CurrentUser() user: CurrentUserPayload) {
    return this.settingsService.createPromo(dto, user);
  }

  @Put('promos/:id')
  updatePromo(@Param('id', ParseUUIDPipe) id: string, @Body() dto: UpdatePromoDto, @CurrentUser() user: CurrentUserPayload) {
    return this.settingsService.updatePromo(id, dto, user);
  }

  @Delete('promos/:id')
  deletePromo(@Param('id', ParseUUIDPipe) id: string, @CurrentUser() user: CurrentUserPayload) {
    return this.settingsService.deletePromo(id, user);
  }
}
