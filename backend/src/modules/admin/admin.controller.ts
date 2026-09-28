import { Body, Controller, Get, HttpCode, HttpStatus, Param, Patch, Post, UseGuards } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';

import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { Roles } from '../../common/decorators/roles.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { AdminService } from './admin.service';
import { InviteAdminDto } from './dto/invite-admin.dto';

@Controller('admin/users')
@UseGuards(AuthGuard)
@Roles('owner')
export class AdminController {
  constructor(
    private adminService: AdminService,
    private configService: ConfigService,
  ) {}

  @Get()
  async getAdminUsers() {
    return this.adminService.getAdminUsers();
  }

  @Post()
  @HttpCode(HttpStatus.CREATED)
  async inviteAdmin(@Body() dto: InviteAdminDto) {
    return this.adminService.inviteAdmin(
      dto.email.trim().toLowerCase(),
      (dto.nama_user || dto.name || '').trim(),
      dto.no_hp?.trim() ?? null,
      dto.alamat?.trim() ?? null,
      this.configService.get<string>('FRONTEND_URL', 'http://localhost:3000'),
    );
  }

  @Patch(':id/name')
  async updateName(@Param('id') userId: string, @Body('nama_user') namaUser: string) {
    return this.adminService.updateAdminName(userId, namaUser);
  }

  @Patch(':id/role')
  async changeRole(@Param('id') userId: string, @Body('role') role: string, @CurrentUser() user: any) {
    return this.adminService.changeUserRole(userId, role, user.id);
  }
}
