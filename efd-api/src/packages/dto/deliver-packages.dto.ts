import { IsOptional, IsString, IsNumber } from 'class-validator'

export class DeliverPackageDto {
  @IsString()
  @IsOptional()
  photoUrl: string

  @IsOptional()
  @IsNumber()
  lat?: number

  @IsOptional()
  @IsNumber()
  lng?: number

  @IsOptional()
  @IsString()
  notes?: string
}
