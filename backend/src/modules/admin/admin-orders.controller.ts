import { Body, Controller, Get, Param, Patch, UseGuards } from '@nestjs/common';

import { Roles } from '../../common/decorators/roles.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { AdminService } from './admin.service';

@Controller('admin/orders')
@UseGuards(AuthGuard)
@Roles('admin', 'owner')
export class AdminOrdersController {
  constructor(private adminService: AdminService) {}

  @Get()
  async getAllOrders() {
    return this.adminService.getAllOrders();
  }

  @Patch(':id/status')
  async updateStatus(@Param('id') orderId: string, @Body('status') status: string) {
    return this.adminService.updateOrderStatus(orderId, status);
  }
}
