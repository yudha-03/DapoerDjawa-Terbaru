import { IsNotEmpty, IsString, MaxLength } from 'class-validator';

export class RecommendationQueryDto {
  @IsString()
  @IsNotEmpty()
  @MaxLength(200)
  product!: string;
}
