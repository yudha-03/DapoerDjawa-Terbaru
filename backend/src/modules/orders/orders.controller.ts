import { BadRequestException, Body, Controller, Param, ParseUUIDPipe, Patch, Post, Query, Get, UseGuards } from '@nestjs/common';

import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { CurrentUserPayload } from '../../types';
import { CheckoutDto } from './dto/checkout.dto';
import { FinalizeOrderDto } from './dto/finalize-order.dto';
import { OrdersService } from './orders.service';

@Controller('orders')
@UseGuards(AuthGuard)
export class OrdersController {
  constructor(private readonly ordersService: OrdersService) {}

  @Get('validate-promo')
  async validatePromo(
    @Query('code') code: string,
    @Query('subtotal') subtotal: string,
  ) {
    const numSubtotal = Number(subtotal) || 0;
    if (numSubtotal <= 0) throw new BadRequestException('Subtotal harus lebih dari 0');
    return this.ordersService.validatePromo(code, numSubtotal);
  }

  @Post('checkout')
  async checkout(@Body() dto: CheckoutDto, @CurrentUser() user: CurrentUserPayload) {
    return this.ordersService.checkout(user.id, dto.promoCode);
  }

  @Patch(':id/finalize')
  async finalizeOrder(
    @Param('id', ParseUUIDPipe) orderId: string,
    @Body() dto: FinalizeOrderDto,
    @CurrentUser() user: CurrentUserPayload,
  ) {
    return this.ordersService.finalizeOrder(orderId, user.id, dto);
  }

  @Patch(':id/cancel')
  async cancelOrder(
    @Param('id', ParseUUIDPipe) orderId: string,
    @CurrentUser() user: CurrentUserPayload,
  ) {
    return this.ordersService.cancelOrderByCustomer(orderId, user.id);
  }
}
