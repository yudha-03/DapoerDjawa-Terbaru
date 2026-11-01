import { IsNotEmpty, IsString, IsUUID } from 'class-validator';

export class TokenizeDto {
  @IsNotEmpty({ message: 'order_id wajib diisi' })
  @IsUUID('4', { message: 'order_id harus berupa UUID yang valid' })
  @IsString()
  order_id!: string;
}
