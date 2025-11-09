import { Injectable, NotFoundException } from '@nestjs/common';
import { CreatePackageDto } from './dto/create-package.dto';
import { UpdatePackageDto } from './dto/update-package.dto';
import { PrismaService } from 'src/prisma/prisma.service';
import { randomUUID } from 'crypto';

@Injectable()
export class PackagesService {
  constructor(private readonly prisma: PrismaService) {}

  async create(createPackageDto: CreatePackageDto) {
    if (
      createPackageDto.pickupAddressId === createPackageDto.deliveryAddressId
    ) {
      throw new NotFoundException(
        'Pickup and delivery addresses cannot be the same',
      );
    }
    return await this.prisma.package.create({
      data: { ...createPackageDto, trackingId: randomUUID() },
    });
  }

  async findAll() {
    return await this.prisma.package.findMany();
  }

  async findOne(id: string) {
    return await this.prisma.package.findUnique({ where: { id: id } });
  }

  async update(id: string, updatePackageDto: UpdatePackageDto) {
    const packageFound = await this.prisma.package.findUnique({
      where: { id: id },
    });
    if (!packageFound) {
      return new NotFoundException('Package not found');
    }
    return await this.prisma.package.update({
      where: { id: id },
      data: updatePackageDto,
    });
  }

  async remove(id: string) {
    const packageFound = await this.prisma.package.findUnique({
      where: { id: id },
    });
    if (!packageFound) {
      return new NotFoundException('Package not found');
    }
    return await this.prisma.package.delete({ where: { id: id } });
  }

  async findByTourId(tourId: string) {
    return await this.prisma.package.findMany({
      where: {
        tourStop: {
          is: { tourId: tourId },
        },
      },
      include: {
        pickupAddress: true,
        deliveryAddress: true,
        tourStop: true,
      }
    });
  }
}
