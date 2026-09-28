import { IsNumber, IsOptional, IsString, Matches, MaxLength, Min } from 'class-validator';

export class FinalizeOrderDto {
  @IsString()
  @MaxLength(100)
  customerName!: string;

  @IsString()
  @MaxLength(20)
  @Matches(/^(\+62|62|0)[0-9]{8,13}$/, { message: 'Format nomor telepon tidak valid' })
  customerPhone!: string;

  @IsString()
  @MaxLength(500)
  shippingAddress!: string;

  @IsString()
  @MaxLength(100)
  shippingCity!: string;

  @IsString()
  @Matches(/^[0-9]{5}$/, { message: 'Kode pos harus 5 digit angka' })
  shippingPostalCode!: string;

  @IsString()
  @MaxLength(100)
  shippingCourier!: string;

  @IsNumber()
  @Min(0)
  shippingCost!: number;

  @IsString()
  @MaxLength(100)
  shippingAreaId!: string;

  @IsOptional()
  @IsString()
  @MaxLength(500)
  customerNote?: string;
}
