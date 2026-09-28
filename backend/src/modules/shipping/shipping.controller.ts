import { Body, Controller, Get, Post, Query, UseGuards } from '@nestjs/common';
import { Throttle } from '@nestjs/throttler';

import { AuthGuard } from '../../common/guards/auth.guard';
import { RatesDto } from './dto/rates.dto';
import { ShippingService } from './shipping.service';

@Controller('shipping')
export class ShippingController {
  constructor(private shippingService: ShippingService) {}

  @Post('rates')
  @UseGuards(AuthGuard)
  async getRates(@Body() dto: RatesDto) {
    return this.shippingService.getRates(dto.destination, dto.weight, dto.length, dto.width, dto.height, dto.itemValue);
  }

  @Get('areas')
  @UseGuards(AuthGuard)
  @Throttle({ default: { limit: 10, ttl: 60000 } })
  async searchAreas(@Query('search') search: string) {
    return this.shippingService.searchAreas(search?.trim());
  }
}
