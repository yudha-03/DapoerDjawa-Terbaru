import { Body, Controller, Get, HttpCode, HttpStatus, Param, ParseUUIDPipe, Patch, Post, UseGuards } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';

import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { Roles } from '../../common/decorators/roles.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { CurrentUserPayload } from '../../types';
import { AdminService } from './admin.service';
import { ChangeRoleDto } from './dto/change-role.dto';
import { InviteAdminDto } from './dto/invite-admin.dto';
import { UpdateNameDto } from './dto/update-name.dto';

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
  async inviteAdmin(@Body() dto: InviteAdminDto, @CurrentUser() user: CurrentUserPayload) {
    return this.adminService.inviteAdmin(
      dto.email.trim().toLowerCase(),
      (dto.name || '').trim(),
      dto.no_hp?.trim() ?? null,
      dto.alamat?.trim() ?? null,
      this.configService.get<string>('FRONTEND_URL', 'http://localhost:3000'),
      user,
    );
  }

  @Patch(':id/name')
  async updateName(@Param('id', ParseUUIDPipe) userId: string, @Body() dto: UpdateNameDto) {
    return this.adminService.updateAdminName(userId, dto.nama_user);
  }

  @Patch(':id/role')
  async changeRole(@Param('id', ParseUUIDPipe) userId: string, @Body() dto: ChangeRoleDto, @CurrentUser() user: CurrentUserPayload) {
    return this.adminService.changeUserRole(userId, dto.role, user);
  }
}
