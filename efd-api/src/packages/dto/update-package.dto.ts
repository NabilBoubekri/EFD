import { IsEnum, IsOptional } from 'class-validator'
import { PackageStatus } from '@prisma/client'

export class UpdatePackageDto {
  @IsOptional()
  @IsEnum(PackageStatus)
  status?: PackageStatus
}
