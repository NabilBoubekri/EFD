import { Module } from '@nestjs/common';
import { CourierService } from './courier.service';
import { CourierController } from './courier.controller';
import { AuthModule } from 'src/auth/auth.module';
import { PrismaModule } from 'src/prisma/prisma.module';

@Module({
  controllers: [CourierController],
  providers: [CourierService],
  imports: [AuthModule, PrismaModule],
})
export class CourierModule {}
