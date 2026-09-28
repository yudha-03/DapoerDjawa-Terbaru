import { ArrayMaxSize, IsArray, IsString } from 'class-validator';

export class BatchRecommendationDto {
  @IsArray()
  @IsString({ each: true })
  @ArrayMaxSize(20)
  productNames!: string[];
}
