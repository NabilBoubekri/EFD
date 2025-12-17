import { Injectable, NotFoundException } from '@nestjs/common';
import { CreatePackageDto } from './dto/create-package.dto';
import { UpdatePackageDto } from './dto/update-package.dto';
import { PrismaService } from 'src/prisma/prisma.service';
import { randomUUID } from 'crypto';
import { Injectable, NotFoundException } from '@nestjs/common'
import { PrismaService } from 'src/prisma/prisma.service'
import { CreatePackageDto } from './dto/create-package.dto'
import { UpdatePackageDto } from './dto/update-package.dto'
import { DeliverPackageDto } from './dto/deliver-packages.dto'
import { PackageStatus } from '@prisma/client'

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
  create(dto: CreatePackageDto) {
    return this.prisma.package.create({
      data: {
        trackingId: dto.trackingId,
        pickupAddressId: dto.pickupAddressId,
        deliveryAddressId: dto.deliveryAddressId
      }
    })
  }

  findAll() {
    return this.prisma.package.findMany({
      include: {
        deliveryAddress: true,
        tourStop: true
      }
    })
  }

  findById(id: string) {
    return this.prisma.package.findUnique({
      where: { id },
      include: {
        deliveryAddress: true,
        tourStop: { include: { tour: true } }
      }
    })
  }

  findByTracking(trackingId: string) {
    return this.prisma.package.findUnique({
      where: { trackingId },
      include: {
        deliveryAddress: true,
        tourStop: { include: { tour: true } }
      }
    })
  }

  update(id: string, dto: UpdatePackageDto) {
    return this.prisma.package.update({
      where: { id },
      data: dto
    })
  }

  async deliver(trackingId: string, dto: DeliverPackageDto) {
    const pkg = await this.prisma.package.findUnique({
      where: { trackingId },
      include: { tourStop: true }
    })

    if (!pkg) throw new NotFoundException('Package not found')

    // 1. Update package
    await this.prisma.package.update({
      where: { id: pkg.id },
      data: { status: PackageStatus.DELIVERED }
    })

    // 2. Mark stop as completed
    if (pkg.tourStop) {
      await this.prisma.tourStop.update({
        where: { id: pkg.tourStop.id },
        data: { completedAt: new Date() }
      })
    }

    // 3. Create proof of delivery
    await this.prisma.proofOfDelivery.create({
      data: {
        packageId: pkg.id,
        photoUrl: dto.photoUrl,
        gpsLat: dto.lat,
        gpsLng: dto.lng,
        notes: dto.notes
      }
    })

    return { success: true }
  }

  remove(id: string) {
    return this.prisma.package.delete({ where: { id } })
  }
}
