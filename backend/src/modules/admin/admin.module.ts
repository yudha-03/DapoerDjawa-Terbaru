import { Module } from '@nestjs/common';

import { PaymentModule } from '../payment/payment.module';
import { AdminController } from './admin.controller';
import { AdminOrdersController } from './admin-orders.controller';
import { AdminProductsController } from './admin-products.controller';
import { AdminService } from './admin.service';

@Module({
  imports: [PaymentModule],
  controllers: [AdminController, AdminOrdersController, AdminProductsController],
  providers: [AdminService],
})
export class AdminModule {}
