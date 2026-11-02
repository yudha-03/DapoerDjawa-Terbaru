import { Body, Controller, ForbiddenException, Get, HttpCode, HttpStatus, Logger, Post, UseGuards } from '@nestjs/common';
import { SkipThrottle } from '@nestjs/throttler';

import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { CurrentUserPayload } from '../../types';
import { TokenizeDto } from './dto/tokenize.dto';
import { PaymentService } from './payment.service';

@Controller('payment')
export class PaymentController {
  private readonly logger = new Logger(PaymentController.name);

  constructor(private paymentService: PaymentService) {}

  @Post('tokenize')
  @UseGuards(AuthGuard)
  async createToken(@Body() dto: TokenizeDto, @CurrentUser() user: CurrentUserPayload) {
    return this.paymentService.createSnapToken(dto.order_id, user.id);
  }

  @Post('webhook')
  @SkipThrottle()
  @HttpCode(HttpStatus.OK)
  async handleWebhook(@Body() body: Record<string, unknown>) {
    try {
      return await this.paymentService.handleWebhook(body);
    } catch (error) {
      // Re-throw auth failures so attacker gets 403, not 200
      if (error instanceof ForbiddenException) throw error;
      const orderId = body?.order_id ?? 'unknown';
      const txStatus = body?.transaction_status ?? 'unknown';
      this.logger.error(
        `Webhook processing failed | order_id=${orderId} transaction_status=${txStatus}`,
        error instanceof Error ? error.stack : String(error),
      );
      // Always return 200 to prevent Midtrans from retrying endlessly
      return { success: false, message: 'Webhook error logged', order_id: orderId };
    }
  }

  @Get('webhook')
  @SkipThrottle()
  webhookHealthCheck() {
    return { success: true, message: 'Midtrans webhook endpoint aktif' };
  }
}
