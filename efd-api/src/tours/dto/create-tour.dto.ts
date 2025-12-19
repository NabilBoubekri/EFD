import { ArrayMinSize, IsArray, IsDateString, IsOptional, IsString } from 'class-validator';

export class CreateTourDto {
  @IsDateString()
  date: string; // ISO

  @IsOptional()
  @IsString()
  courierId?: string;

  @IsArray()
  @ArrayMinSize(1)
  @IsString({ each: true })
  packageIds: string[];
}
