import { Module } from '@nestjs/common';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { PrismaService } from './prisma/prisma.service';
import { PrismaModule } from './prisma/prisma.module';
import { AuthModule } from './auth/auth.module';
import { UsersModule } from './users/users.module';
import { CourierModule } from './courier/courier.module';
import { ToursModule } from './tours/tours.module';
import { AddressModule } from './address/address.module';
import { PackagesModule } from './packages/packages.module';
import { ConfigModule } from '@nestjs/config';

@Module({
  imports: [ConfigModule.forRoot({ isGlobal: true }), PrismaModule, AuthModule, UsersModule, CourierModule, ToursModule, AddressModule, PackagesModule],
  controllers: [AppController, ],
  providers: [AppService, PrismaService],
})
export class AppModule {}
