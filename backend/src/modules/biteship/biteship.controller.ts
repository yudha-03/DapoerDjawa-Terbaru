import * as crypto from 'crypto';

import { Body, Controller, ForbiddenException, Get, Headers, HttpCode, HttpStatus, Logger, Post, UseGuards } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { SkipThrottle } from '@nestjs/throttler';

import { Roles } from '../../common/decorators/roles.decorator';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { BiteshipWebhookPayload, CurrentUserPayload } from '../../types';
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
  async createOrder(@Body() dto: CreateBiteshipOrderDto, @CurrentUser() user: CurrentUserPayload) {
    return this.biteshipService.createOrder(dto.orderId.trim(), user);
  }

  @Post('tracking')
  @UseGuards(AuthGuard)
  async trackPackage(@Body() dto: TrackingDto, @CurrentUser() user: CurrentUserPayload) {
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
    // Biteship sends empty body ping on webhook installation — respond OK immediately
    if (!body || Object.keys(body).length === 0) {
      return { success: true, message: 'Webhook endpoint is active' };
    }

    let verifiedPayload: BiteshipWebhookPayload = body as BiteshipWebhookPayload;
    if (signature) {
      this.verifyWebhookSignature(String(signature), body);
    } else if (body.order_id) {
      verifiedPayload = await this.biteshipService.verifyWebhookViaApi(body as BiteshipWebhookPayload);
    } else {
      throw new ForbiddenException('Webhook signature tidak valid');
    }

    return this.biteshipService.handleWebhook(verifiedPayload);
  }

  @Get('webhook')
  @SkipThrottle()
  webhookHealthCheck() {
    return { success: true, message: 'Biteship webhook endpoint aktif' };
  }

  private verifyWebhookSignature(signature: string, _body: Record<string, unknown>): void {
    const webhookSecret = this.configService.get<string>('BITESHIP_WEBHOOK_SECRET');
    if (!webhookSecret) {
      this.logger.error('BITESHIP_WEBHOOK_SECRET not configured — rejecting webhook for security');
      throw new ForbiddenException('Webhook secret not configured');
    }
    if (!signature) throw new ForbiddenException('Webhook signature tidak valid');
    const sigBuf = Buffer.from(signature, 'utf8');
    const secretBuf = Buffer.from(webhookSecret, 'utf8');
    if (sigBuf.length !== secretBuf.length || !crypto.timingSafeEqual(sigBuf, secretBuf)) {
      throw new ForbiddenException('Webhook signature tidak valid');
    }
  }
}
