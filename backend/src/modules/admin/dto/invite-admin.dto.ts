import { IsEmail, IsNotEmpty, IsOptional, IsString } from 'class-validator';

export class InviteAdminDto {
  @IsEmail({}, { message: 'Email wajib diisi dan valid.' })
  @IsNotEmpty()
  email!: string;

  /**
   * Legacy field — frontend sends `name` instead.
   * Kept for backwards compatibility; controller uses `nama_user || name`.
   */
  @IsOptional()
  @IsString()
  nama_user?: string;

  /** Primary field used by frontend for admin name. */
  @IsOptional()
  @IsString()
  name?: string;

  @IsOptional()
  @IsString()
  no_hp?: string;

  @IsOptional()
  @IsString()
  alamat?: string;
}
