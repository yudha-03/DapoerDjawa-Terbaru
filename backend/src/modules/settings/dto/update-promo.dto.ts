import { IsBoolean, IsDateString, IsIn, IsNumber, IsOptional, IsString, Matches, MaxLength, Min, ValidateIf } from 'class-validator';

export class UpdatePromoDto {
  @IsOptional()
  @IsString()
  @MaxLength(50)
  @Matches(/^[A-Z0-9_]+$/, { message: 'Kode promo hanya boleh huruf kapital, angka, dan underscore' })
  code?: string;

  @IsOptional()
  @IsString()
  @IsIn(['nominal', 'percentage'])
  discount_type?: string;

  @IsOptional()
  @IsNumber()
  @Min(1, { message: 'Nilai diskon minimal 1' })
  discount_value?: number;

  @IsOptional()
  @ValidateIf((_o, v) => v !== null)
  @IsNumber()
  @Min(0)
  max_discount?: number | null;

  @IsOptional()
  @ValidateIf((_o, v) => v !== null)
  @IsNumber()
  @Min(0)
  min_order_value?: number | null;

  @IsOptional()
  @ValidateIf((_o, v) => v !== null)
  @IsNumber()
  @Min(1)
  usage_limit?: number | null;

  @IsOptional()
  @IsBoolean()
  is_active?: boolean;

  @IsOptional()
  @ValidateIf((_o, v) => v !== null)
  @IsDateString({}, { message: 'start_date harus berupa tanggal ISO 8601 yang valid' })
  start_date?: string | null;

  @IsOptional()
  @ValidateIf((_o, v) => v !== null)
  @IsDateString({}, { message: 'end_date harus berupa tanggal ISO 8601 yang valid' })
  end_date?: string | null;
}
