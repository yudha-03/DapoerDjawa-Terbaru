import { Type } from 'class-transformer';
import { IsInt, IsNumber, IsOptional, IsString, Min } from 'class-validator';

export class UpdateProductDto {
  @IsOptional()
  @IsString()
  nama_produk?: string;

  @IsOptional()
  @IsString()
  deskripsi?: string;

  @IsOptional()
  @IsString()
  ukuran?: string;

  @IsOptional()
  @Type(() => Number)
  @IsNumber()
  @Min(1, { message: 'Harga produk minimal Rp1.' })
  price?: number;

  @IsOptional()
  @Type(() => Number)
  @IsInt()
  @Min(0, { message: 'Stok produk tidak boleh negatif.' })
  stok?: number;

  @IsOptional()
  @Type(() => Number)
  @IsInt()
  @Min(1, { message: 'Berat kemasan minimal 1 gram.' })
  berat?: number;

  @IsOptional()
  @Type(() => Number)
  @IsNumber()
  @Min(0.1, { message: 'Tinggi kemasan harus lebih dari 0.' })
  tinggi?: number;

  @IsOptional()
  @Type(() => Number)
  @IsNumber()
  @Min(0.1, { message: 'Diameter kemasan harus lebih dari 0.' })
  diameter?: number;

  @IsOptional()
  @IsString()
  img?: string | null;

  @IsOptional()
  @IsString()
  foto_2?: string | null;

  @IsOptional()
  @IsString()
  foto_3?: string | null;
}
