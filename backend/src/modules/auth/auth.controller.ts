import { Controller, Delete, UseGuards } from '@nestjs/common';

import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { AuthGuard } from '../../common/guards/auth.guard';
import { CurrentUserPayload } from '../../types';
import { AuthService } from './auth.service';

@Controller('auth')
@UseGuards(AuthGuard)
export class AuthController {
  constructor(private readonly authService: AuthService) {}

  /** Self-delete for rejected OAuth users (non-gmail.com domain) */
  @Delete('reject-oauth')
  async rejectOAuth(@CurrentUser() user: CurrentUserPayload) {
    return this.authService.rejectOAuthUser(user.id, user.email);
  }
}
