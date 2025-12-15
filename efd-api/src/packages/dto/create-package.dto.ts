import { IsString } from 'class-validator'

export class CreatePackageDto {
  @IsString()
  trackingId: string

  @IsString()
  pickupAddressId: string

  @IsString()
  deliveryAddressId: string
}
