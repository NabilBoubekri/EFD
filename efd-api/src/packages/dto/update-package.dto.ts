import { IsEnum, IsNumber, IsOptional, ValidateNested } from 'class-validator';
import { PackageStatus } from '@prisma/client';
import { Type } from 'class-transformer';
import { CreateAddressDto } from 'src/address/dto/create-address.dto';

export class UpdatePackageDto {
  @IsOptional()
  @IsEnum(PackageStatus)
  status?: PackageStatus;

  @IsOptional()
  @IsNumber()
  weight?: number;

  @ValidateNested()
  @Type(() => CreateAddressDto)
  pickupAddress?: CreateAddressDto;  

  @ValidateNested()
  @Type(() => CreateAddressDto)
  deliveryAddress?: CreateAddressDto;
}
