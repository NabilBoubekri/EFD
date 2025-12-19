import { IsDateString, IsOptional, IsString, IsEnum } from 'class-validator';
import { TourStatus } from '@prisma/client';

export class UpdateTourDto {
  @IsOptional()
  @IsDateString()
  date?: string;

  @IsOptional()
  @IsEnum(TourStatus)
  status?: TourStatus;

  @IsOptional()
  @IsString()
  courierId?: string | null;
}
