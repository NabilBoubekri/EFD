import { TourStatus } from 'src/common/enums/tour-status.enum';
import {
  IsArray,
  IsDate,
  IsDateString,
  IsEnum,
  IsOptional,
  IsString,
} from 'class-validator';
import { Transform, Type } from 'class-transformer';

export class CreateTourDto {
  @IsOptional()
  @IsEnum(TourStatus, {
    message: 'tourStatus must be a valid TourStatus enum value',
  })
  status: TourStatus;

  @IsOptional()
  @IsString()
  courierId: string;

  @IsOptional()
  @Transform(({ value }) => {
    if (value == null || value === '') return undefined;
    if (typeof value === 'string') {
      return value.includes('T')
        ? new Date(value)
        : new Date(`${value}T00:00:00.000Z`);
    }
    return value;
  }, { toClassOnly: true })
  @Type(() => Date)
  @IsDate()
  date: Date;

  @IsOptional()
  @IsDateString()
  assignedAt: Date;

  // TODO: Décommenter quand les stops seront gérés
  // @IsOptional()
  // @IsArray()
  // @IsString({ each: true })
  // stops: string[];
}
