import { Type } from 'class-transformer';
import { IsInt, IsNotEmpty, IsNumber, IsOptional, IsString, Min } from 'class-validator';

export class CreateProductDto {
  @IsString()
  @IsNotEmpty({ message: 'Nama produk wajib diisi.' })
  nama_produk!: string;

  @IsOptional()
  @IsString()
  deskripsi?: string;

  @IsString()
  @IsNotEmpty({ message: 'Ukuran / varian wajib diisi.' })
  ukuran!: string;

  @Type(() => Number)
  @IsNumber()
  @Min(1, { message: 'Harga produk minimal Rp1.' })
  price!: number;

  @Type(() => Number)
  @IsInt()
  @Min(0, { message: 'Stok produk tidak boleh negatif.' })
  stok!: number;

  @Type(() => Number)
  @IsInt()
  @Min(1, { message: 'Berat kemasan minimal 1 gram.' })
  berat!: number;

  @Type(() => Number)
  @IsNumber()
  @Min(0.1, { message: 'Tinggi kemasan harus lebih dari 0.' })
  tinggi!: number;

  @Type(() => Number)
  @IsNumber()
  @Min(0.1, { message: 'Diameter kemasan harus lebih dari 0.' })
  diameter!: number;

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
