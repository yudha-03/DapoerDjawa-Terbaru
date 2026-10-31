import { Body, Controller, Get, Param, ParseUUIDPipe, Patch, UseGuards } from '@nestjs/common';

import { Roles } from '../../common/decorators/roles.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { AdminService } from './admin.service';
import { UpdateOrderStatusDto } from './dto/update-order-status.dto';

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
  async updateStatus(@Param('id', ParseUUIDPipe) orderId: string, @Body() dto: UpdateOrderStatusDto) {
    return this.adminService.updateOrderStatus(orderId, dto.status);
  }
}
