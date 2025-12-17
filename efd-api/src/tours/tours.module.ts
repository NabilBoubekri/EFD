import { Module } from '@nestjs/common';
import { ToursService } from './tours.service';
import { ToursController } from './tours.controller';
import { PrismaModule } from 'src/prisma/prisma.module';
import { AuthModule } from 'src/auth/auth.module';

@Module({
  controllers: [ToursController],
  providers: [ToursService],
  imports: [PrismaModule, AuthModule]
})
export class ToursModule {}
