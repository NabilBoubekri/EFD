import { Type } from "class-transformer";
import { IsNumber, IsOptional, IsString } from "class-validator";

export class CreateAddressDto {
    @IsString()
    street: string;

    @IsString()
    city: string;

    @IsString()
    postalCode: string;

    @IsString()
    country: string;

    @IsOptional()
    @Type(() => Number)
    @IsNumber()
    lat?: number;

    @IsOptional()
    @Type(() => Number)
    @IsNumber()    
    lng?: number;
}