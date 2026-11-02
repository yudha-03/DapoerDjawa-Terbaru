import { BadRequestException } from '@nestjs/common';
import { Test, TestingModule } from '@nestjs/testing';

import { AuthService } from './auth.service';
import { SupabaseService } from '../../config/supabase.config';

describe('AuthService', () => {
  let service: AuthService;
  let mockDeleteUser: jest.Mock;

  beforeEach(async () => {
    mockDeleteUser = jest.fn();

    const module: TestingModule = await Test.createTestingModule({
      providers: [
        AuthService,
        {
          provide: SupabaseService,
          useValue: {
            adminClient: {
              auth: { admin: { deleteUser: mockDeleteUser } },
            },
          },
        },
      ],
    }).compile();

    service = module.get<AuthService>(AuthService);
  });

  describe('rejectOAuthUser', () => {
    it('throws BadRequestException for @gmail.com email', async () => {
      await expect(
        service.rejectOAuthUser('user-1', 'test@gmail.com'),
      ).rejects.toThrow(BadRequestException);

      expect(mockDeleteUser).not.toHaveBeenCalled();
    });

    it('deletes non-gmail user successfully', async () => {
      mockDeleteUser.mockResolvedValue({ error: null });

      const result = await service.rejectOAuthUser('user-2', 'test@yahoo.com');

      expect(mockDeleteUser).toHaveBeenCalledWith('user-2');
      expect(result).toEqual({
        success: true,
        message: 'Akun non-gmail berhasil dihapus.',
      });
    });

    it('throws BadRequestException when Supabase delete fails', async () => {
      mockDeleteUser.mockResolvedValue({
        error: { message: 'User not found' },
      });

      await expect(
        service.rejectOAuthUser('user-3', 'test@outlook.com'),
      ).rejects.toThrow(BadRequestException);
    });

    it('rejects subdomain gmail addresses (not @gmail.com)', async () => {
      mockDeleteUser.mockResolvedValue({ error: null });

      // user@mail.gmail.com is NOT @gmail.com
      const result = await service.rejectOAuthUser('user-4', 'test@mail.gmail.com');

      expect(mockDeleteUser).toHaveBeenCalledWith('user-4');
      expect(result.success).toBe(true);
    });

    it('handles edge case: uppercase Gmail domain', async () => {
      // endsWith is case-sensitive, so GMAIL.COM should NOT match
      mockDeleteUser.mockResolvedValue({ error: null });

      const result = await service.rejectOAuthUser('user-5', 'test@GMAIL.COM');

      expect(mockDeleteUser).toHaveBeenCalledWith('user-5');
      expect(result.success).toBe(true);
    });
  });
});
