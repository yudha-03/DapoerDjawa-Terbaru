import { IsIn, IsString } from 'class-validator';

const VALID_STATUSES = [
  'pending',
  'paid',
  'shipped',
  'delivered',
  'cancelled',
  'refunded',
  'returned',
  'cancel_requested',
] as const;

export class UpdateOrderStatusDto {
  @IsString()
  @IsIn(VALID_STATUSES, {
    message: `Status tidak valid. Status yang diizinkan: ${VALID_STATUSES.join(', ')}`,
  })
  status!: string;
}
