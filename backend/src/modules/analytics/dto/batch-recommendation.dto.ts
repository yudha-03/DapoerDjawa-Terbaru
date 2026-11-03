import { ArrayMaxSize, IsArray, IsString, MaxLength } from 'class-validator';

export class BatchRecommendationDto {
  @IsArray()
  @IsString({ each: true })
  @MaxLength(200, { each: true })
  @ArrayMaxSize(20)
  productNames!: string[];
}
