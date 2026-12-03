import { Body, Controller, Delete, HttpCode, HttpStatus, Param, ParseUUIDPipe, Patch, Post, UseGuards } from '@nestjs/common';

import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { Roles } from '../../common/decorators/roles.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { CurrentUserPayload } from '../../types';
import { AdminService } from './admin.service';
import { CreateProductDto } from './dto/create-product.dto';
import { UpdateProductDto } from './dto/update-product.dto';

@Controller('admin/products')
@UseGuards(AuthGuard)
@Roles('admin', 'owner')
export class AdminProductsController {
  constructor(private readonly adminService: AdminService) {}

  @Post()
  @HttpCode(HttpStatus.CREATED)
  async createProduct(@Body() dto: CreateProductDto, @CurrentUser() user: CurrentUserPayload) {
    return this.adminService.createProduct(dto, user);
  }

  @Patch(':id')
  async updateProduct(
    @Param('id', ParseUUIDPipe) variantId: string,
    @Body() dto: UpdateProductDto,
    @CurrentUser() user: CurrentUserPayload,
  ) {
    return this.adminService.updateProduct(variantId, dto, user);
  }

  @Delete(':id')
  async deleteProduct(
    @Param('id', ParseUUIDPipe) variantId: string,
    @CurrentUser() user: CurrentUserPayload,
  ) {
    return this.adminService.deleteProduct(variantId, user);
  }
}
