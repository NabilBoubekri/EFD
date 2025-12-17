import { Module } from '@nestjs/common';
import { AddressService } from './address.service';
import { PrismaModule } from 'src/prisma/prisma.module';

@Module({
  providers: [AddressService],
  exports: [AddressService],
  imports: [PrismaModule],
})
export class AddressModule {}
