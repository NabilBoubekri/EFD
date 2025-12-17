import { IsEnum, IsNumber, IsOptional } from 'class-validator'
import { PackageStatus } from '@prisma/client'

export class UpdatePackageDto {
  @IsOptional()
  @IsEnum(PackageStatus)
  status?: PackageStatus;

  @IsOptional()
  @IsNumber()
  weight?: number;
}
