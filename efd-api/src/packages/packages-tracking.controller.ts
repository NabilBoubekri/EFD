import { Controller, Get, Param } from '@nestjs/common';
import { PackagesService } from './packages.service';

@Controller('public/packages')
export class PackagesTrackingController {
  constructor(private readonly packagesService: PackagesService) {}

  @Get('track/:trackingId')
  track(@Param('trackingId') trackingId: string) {
    return this.packagesService.findByTrackingId(trackingId);
  }
}