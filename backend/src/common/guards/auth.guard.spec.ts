import { UnauthorizedException, ForbiddenException } from '@nestjs/common';
import { Reflector } from '@nestjs/core';

import { AuthGuard } from './auth.guard';

describe('AuthGuard', () => {
  let guard: AuthGuard;
  let supabase: any;
  let reflector: Reflector;

  const mockUser = { id: 'user-1', email: 'lo@test.com' };
  const mockProfile = { role: 'customer', nama_user: 'LO', email: 'lo@test.com' };

  const makeCtx = (authHeader?: string) => {
    const request: Record<string, any> = { headers: {} };
    if (authHeader !== undefined) {
      request.headers['authorization'] = authHeader;
    }
    return {
      switchToHttp: () => ({ getRequest: () => request }),
      getHandler: () => ({}),
      getClass: () => ({}),
      _request: request,
    } as any;
  };

  beforeEach(() => {
    supabase = {
      adminClient: {
        auth: { getUser: jest.fn() },
        from: jest.fn().mockReturnValue({
          select: jest.fn().mockReturnValue({
            eq: jest.fn().mockReturnValue({
              single: jest.fn().mockResolvedValue({ data: mockProfile }),
            }),
          }),
        }),
      },
    };
    reflector = new Reflector();
    guard = new AuthGuard(supabase, reflector);
  });

  it('allows request with valid token and sets user on request', async () => {
    supabase.adminClient.auth.getUser.mockResolvedValue({ data: { user: mockUser }, error: null });
    jest.spyOn(reflector, 'getAllAndOverride').mockReturnValue(undefined);

    const ctx = makeCtx('Bearer valid-token');
    const result = await guard.canActivate(ctx);

    expect(result).toBe(true);
    expect(ctx._request.user).toEqual(expect.objectContaining({ id: 'user-1', role: 'customer' }));
  });

  it('throws UnauthorizedException when authorization header missing', async () => {
    const ctx = makeCtx();
    await expect(guard.canActivate(ctx)).rejects.toThrow(UnauthorizedException);
  });

  it('throws UnauthorizedException for non-Bearer header', async () => {
    const ctx = makeCtx('Basic abc123');
    await expect(guard.canActivate(ctx)).rejects.toThrow(UnauthorizedException);
  });

  it('throws UnauthorizedException when token is invalid', async () => {
    supabase.adminClient.auth.getUser.mockResolvedValue({ data: { user: null }, error: { message: 'bad' } });

    const ctx = makeCtx('Bearer bad-token');
    await expect(guard.canActivate(ctx)).rejects.toThrow(UnauthorizedException);
  });

  it('throws UnauthorizedException when getUser returns no user', async () => {
    supabase.adminClient.auth.getUser.mockResolvedValue({ data: { user: null }, error: null });

    const ctx = makeCtx('Bearer orphan-token');
    await expect(guard.canActivate(ctx)).rejects.toThrow(UnauthorizedException);
  });

  it('throws ForbiddenException when user role does not match required roles', async () => {
    supabase.adminClient.auth.getUser.mockResolvedValue({ data: { user: mockUser }, error: null });
    jest.spyOn(reflector, 'getAllAndOverride').mockReturnValue(['admin']);

    const ctx = makeCtx('Bearer valid-token');
    await expect(guard.canActivate(ctx)).rejects.toThrow(ForbiddenException);
  });

  it('allows any authenticated user when route has no @Roles', async () => {
    supabase.adminClient.auth.getUser.mockResolvedValue({ data: { user: mockUser }, error: null });
    jest.spyOn(reflector, 'getAllAndOverride').mockReturnValue(undefined);

    const ctx = makeCtx('Bearer valid-token');
    const result = await guard.canActivate(ctx);

    expect(result).toBe(true);
  });

  it('allows user whose role matches one of the required roles', async () => {
    supabase.adminClient.auth.getUser.mockResolvedValue({ data: { user: mockUser }, error: null });
    jest.spyOn(reflector, 'getAllAndOverride').mockReturnValue(['admin', 'customer']);

    const ctx = makeCtx('Bearer valid-token');
    const result = await guard.canActivate(ctx);

    expect(result).toBe(true);
  });

  it('throws ForbiddenException when profile has no role', async () => {
    supabase.adminClient.auth.getUser.mockResolvedValue({ data: { user: mockUser }, error: null });
    supabase.adminClient.from.mockReturnValue({
      select: jest.fn().mockReturnValue({
        eq: jest.fn().mockReturnValue({
          single: jest.fn().mockResolvedValue({ data: { role: null, nama_user: 'LO' } }),
        }),
      }),
    });
    jest.spyOn(reflector, 'getAllAndOverride').mockReturnValue(['admin']);

    const ctx = makeCtx('Bearer valid-token');
    await expect(guard.canActivate(ctx)).rejects.toThrow(ForbiddenException);
  });
});
