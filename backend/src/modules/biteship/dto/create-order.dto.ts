import { IsNotEmpty, IsString, IsUUID } from 'class-validator';

export class CreateBiteshipOrderDto {
  @IsNotEmpty({ message: 'orderId wajib diisi' })
  @IsUUID('4', { message: 'orderId harus berupa UUID yang valid' })
  @IsString()
  orderId!: string;
}
