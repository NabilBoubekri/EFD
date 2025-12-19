import { Injectable, NotFoundException } from '@nestjs/common';
import { CreatePackageDto } from './dto/create-package.dto';
import { UpdatePackageDto } from './dto/update-package.dto';
import { PrismaService } from 'src/prisma/prisma.service';
import { randomUUID } from 'crypto';
import { DeliverPackageDto } from './dto/deliver-packages.dto';
import { PackageStatus } from '@prisma/client';

@Injectable()
export class PackagesService {
  constructor(private readonly prisma: PrismaService) {}

  async create(dto: CreatePackageDto, userId: string) {
    const { pickupAddress, deliveryAddress, weight } = dto;

    return this.prisma.$transaction(async (tx) => {
      const pickup = await tx.address.create({
        data: {
          street: pickupAddress.street,
          city: pickupAddress.city,
          postalCode: pickupAddress.postalCode,
          country: pickupAddress.country,
        },
      });

      const delivery = await tx.address.create({
        data: {
          street: deliveryAddress.street,
          city: deliveryAddress.city,
          postalCode: deliveryAddress.postalCode,
          country: deliveryAddress.country,
        },
      });

      const pkg = await tx.package.create({
        data: {
          trackingId: randomUUID(),
          pickupAddressId: pickup.id,
          deliveryAddressId: delivery.id,
          clientId: userId,
          weight,
        },
        include: {
          pickupAddress: true,
          deliveryAddress: true,
        },
      });

      return pkg;
    });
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
    const data: any = {
      status: updatePackageDto.status,
      weight: updatePackageDto.weight,
      ...(updatePackageDto.pickupAddress && {
        pickupAddress: {
          update: {
            ...updatePackageDto.pickupAddress,
          },
        },
      }),
      ...(updatePackageDto.deliveryAddress && {
        deliveryAddress: {
          update: {
            ...updatePackageDto.deliveryAddress,
          },
        },
      }),
    };
    return await this.prisma.package.update({
      where: { id: id },
      include: { pickupAddress: true, deliveryAddress: true },
      data: data,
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
      },
    });
  }

  findAll(filters?: { status?: PackageStatus }) {
    const where: any = {};
    if (filters?.status) where.status = filters.status;

    return this.prisma.package.findMany({
      where,
      orderBy: { createdAt: 'desc' },
      include: {
        pickupAddress: true,
        deliveryAddress: true,
        client: { select: { id: true, email: true, role: true } },
        proof: true,
        tourStop: { select: { id: true, tourId: true, sequence: true } },
      },
    });
  }

  findById(id: string) {
    return this.prisma.package.findUnique({
      where: { id },
      include: {
        deliveryAddress: true,
        tourStop: { include: { tour: true } },
      },
    });
  }

  findByTracking(trackingId: string) {
    return this.prisma.package.findUnique({
      where: { trackingId },
      include: {
        pickupAddress: true,
        deliveryAddress: true,
        tourStop: {
          include: {
            tour: {
              include: {
                stops: {
                  orderBy: { sequence: 'asc' },
                  include: {
                    package: {
                      include: {
                        pickupAddress: true,
                        deliveryAddress: true,
                      },
                    },
                  },
                },
              },
            },
          },
        },
      },
    });
  }

  async deliver(trackingId: string, dto: DeliverPackageDto) {
    const pkg = await this.prisma.package.findUnique({
      where: { trackingId },
      include: { tourStop: true },
    });

    if (!pkg) throw new NotFoundException('Package not found');

    // 1. Update package
    await this.prisma.package.update({
      where: { id: pkg.id },
      data: { status: PackageStatus.DELIVERED },
    });

    // 2. Mark stop as completed
    if (pkg.tourStop) {
      await this.prisma.tourStop.update({
        where: { id: pkg.tourStop.id },
        data: { completedAt: new Date() },
      });
    }

    // 3. Create proof of delivery
    await this.prisma.proofOfDelivery.create({
      data: {
        packageId: pkg.id,
        photoUrl: dto.photoUrl,
        gpsLat: dto.lat,
        gpsLng: dto.lng,
        notes: dto.notes,
      },
    });

    return { success: true };
  }

  async findAllForClient(userId: string) {
    return await this.prisma.package.findMany({
      where: { clientId: userId },
      include: {
        pickupAddress: true,
        deliveryAddress: true,
      },
    });
  }

  async findByTrackingId(trackingId: string) {
    const pkg = await this.prisma.package.findUnique({
      where: { trackingId },
      include: {
        pickupAddress: true,
        deliveryAddress: true,
        proof: true,
      },
    });

    if (!pkg) {
      throw new NotFoundException('Package not found');
    }

    return pkg;
  }
}
