import { PackageStatus } from "@prisma/client";
import { IsEnum, IsOptional, IsString } from "class-validator";

export class CreatePackageDto {
    @IsOptional()
    @IsEnum(PackageStatus, { message: 'status must be a valid PackageStatus enum value' })
    status?: PackageStatus;

    @IsString()
    pickupAddressId: string;

    @IsString()
    deliveryAddressId: string;
}
