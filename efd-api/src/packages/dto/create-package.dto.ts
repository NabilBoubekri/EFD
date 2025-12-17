import { PackageStatus } from '@prisma/client';
import { Type } from 'class-transformer';
import { IsEnum, IsNumber, IsOptional, IsString, ValidateNested } from 'class-validator';
import { CreateAddressDto } from 'src/address/dto/create-address.dto';

export class CreatePackageDto {
  @IsOptional()
  @IsEnum(PackageStatus, {
    message: 'status must be a valid PackageStatus enum value',
  })
  status?: PackageStatus;

  @ValidateNested()
  @Type(() => CreateAddressDto)
  pickupAddress: CreateAddressDto;

  @ValidateNested()
  @Type(() => CreateAddressDto)
  deliveryAddress: CreateAddressDto;

  @IsOptional()
  trackingId: string;

  @IsNumber()
  weight: number;
}
