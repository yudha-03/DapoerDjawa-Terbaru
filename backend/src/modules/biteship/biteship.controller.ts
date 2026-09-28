import * as crypto from 'crypto';

import { Body, Controller, ForbiddenException, Get, Headers, HttpCode, HttpStatus, Logger, Post, UseGuards } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { SkipThrottle } from '@nestjs/throttler';

import { Roles } from '../../common/decorators/roles.decorator';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { BiteshipService } from './biteship.service';
import { CreateBiteshipOrderDto } from './dto/create-order.dto';
import { TrackingDto } from './dto/tracking.dto';

@Controller('biteship')
export class BiteshipController {
  constructor(
    private biteshipService: BiteshipService,
    private configService: ConfigService,
  ) {}

  @Post('order')
  @UseGuards(AuthGuard)
  @Roles('admin', 'owner')
  async createOrder(@Body() dto: CreateBiteshipOrderDto) {
    return this.biteshipService.createOrder(dto.orderId.trim());
  }

  @Post('tracking')
  @UseGuards(AuthGuard)
  async trackPackage(@Body() dto: TrackingDto, @CurrentUser() user: any) {
    return this.biteshipService.trackPackage(dto.resi, dto.courier, user.id);
  }

  private readonly logger = new Logger(BiteshipController.name);

  @Post('webhook')
  @SkipThrottle()
  @HttpCode(HttpStatus.OK)
  async handleWebhook(
    @Body() body: Record<string, any>,
    @Headers('x-biteship-signature') signature?: string,
  ) {
    const webhookSecret = this.configService.get<string>('BITESHIP_WEBHOOK_SECRET');
    if (!webhookSecret) {
      this.logger.error('BITESHIP_WEBHOOK_SECRET is not configured — rejecting all webhooks');
      throw new ForbiddenException('Webhook tidak dikonfigurasi');
    }
    const sig = String(signature || '');
    if (!sig || sig.length !== webhookSecret.length ||
        !crypto.timingSafeEqual(Buffer.from(sig, 'utf8'), Buffer.from(webhookSecret, 'utf8'))) {
      throw new ForbiddenException('Webhook signature tidak valid');
    }
    return this.biteshipService.handleWebhook(body);
  }

  @Get('webhook')
  @SkipThrottle()
  webhookHealthCheck() {
    return { success: true, message: 'Biteship webhook endpoint aktif' };
  }
}
