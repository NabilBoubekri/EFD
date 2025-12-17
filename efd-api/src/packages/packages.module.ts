import { Module } from '@nestjs/common';
import { PackagesService } from './packages.service';
import { PackagesController } from './packages.controller';
import { PrismaModule } from 'src/prisma/prisma.module';
import { AuthModule } from 'src/auth/auth.module';
import { PackagesTrackingController } from './packages-tracking.controller';

@Module({
  controllers: [PackagesController, PackagesTrackingController],
  providers: [PackagesService],
  imports: [PrismaModule, AuthModule],
})
export class PackagesModule {}
