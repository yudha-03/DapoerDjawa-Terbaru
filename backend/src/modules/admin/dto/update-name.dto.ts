import { IsNotEmpty, IsString, MaxLength } from 'class-validator';

export class UpdateNameDto {
  @IsString()
  @IsNotEmpty({ message: 'Nama user wajib diisi.' })
  @MaxLength(100)
  nama_user!: string;
}
