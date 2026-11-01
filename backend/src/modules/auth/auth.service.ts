import { BadRequestException, Injectable, Logger } from '@nestjs/common';

import { SupabaseService } from '../../config/supabase.config';

@Injectable()
export class AuthService {
  private readonly logger = new Logger(AuthService.name);

  constructor(private readonly supabaseService: SupabaseService) {}

  /** Delete a user from auth.users if their email domain is not @gmail.com */
  async rejectOAuthUser(userId: string, email: string) {
    if (email.endsWith('@gmail.com')) {
      throw new BadRequestException('Akun @gmail.com tidak perlu dihapus.');
    }

    const supabase = this.supabaseService.adminClient;
    const { error } = await supabase.auth.admin.deleteUser(userId);

    if (error) {
      this.logger.error(`Failed to delete rejected OAuth user ${userId}: ${error.message}`);
      throw new BadRequestException('Gagal menghapus akun.');
    }

    this.logger.log(`Rejected OAuth user deleted: ${email} (${userId})`);
    return { success: true, message: 'Akun non-gmail berhasil dihapus.' };
  }
}
