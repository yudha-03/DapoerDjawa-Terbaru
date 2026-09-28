import {
  CanActivate,
  ExecutionContext,
  ForbiddenException,
  Injectable,
  UnauthorizedException,
} from '@nestjs/common';
import { Reflector } from '@nestjs/core';

import { SupabaseService } from '../../config/supabase.config';
import { ROLES_KEY } from '../decorators/roles.decorator';

@Injectable()
export class AuthGuard implements CanActivate {
  constructor(
    private supabase: SupabaseService,
    private reflector: Reflector,
  ) {}

  async canActivate(ctx: ExecutionContext): Promise<boolean> {
    const request = ctx.switchToHttp().getRequest();
    const authHeader = request.headers['authorization'];
    if (!authHeader) throw new UnauthorizedException('Authorization header diperlukan');
    if (!authHeader.toLowerCase().startsWith('bearer ')) {
      throw new UnauthorizedException('Format authorization header tidak valid');
    }
    const token = authHeader.substring(7).trim();
    const { data: { user }, error } = await this.supabase.adminClient.auth.getUser(token);
    if (error || !user) throw new UnauthorizedException('Token tidak valid');
    const { data: profile } = await this.supabase.adminClient
      .from('users')
      .select('role, nama_user, email')
      .eq('id_user', user.id)
      .single();
    request.user = { ...user, role: profile?.role, nama_user: profile?.nama_user };
    const requiredRoles = this.reflector.getAllAndOverride<string[]>(ROLES_KEY, [
      ctx.getHandler(),
      ctx.getClass(),
    ]);
    if (requiredRoles?.length && (!profile?.role || !requiredRoles.includes(profile.role))) {
      throw new ForbiddenException('Akses ditolak — role tidak sesuai');
    }
    return true;
  }
}
