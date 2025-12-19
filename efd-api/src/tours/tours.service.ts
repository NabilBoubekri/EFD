import { BadRequestException, Injectable, NotFoundException } from '@nestjs/common';
import { PrismaService } from 'src/prisma/prisma.service';
import { CreateTourDto } from './dto/create-tour.dto';
import { UpdateTourDto } from './dto/update-tour.dto';
import { PackageStatus, TourStatus, UserRole } from '@prisma/client';

@Injectable()
export class ToursService {
  constructor(private readonly prisma: PrismaService) {}

  private tourInclude = {
    courier: { select: { id: true, email: true, role: true } },
    stops: {
      orderBy: { sequence: 'asc' as const },
      include: {
        proof: true,
        package: {
          include: {
            pickupAddress: true,
            deliveryAddress: true,
            proof: true,
          },
        },
      },
    },
  };

  async create(dto: CreateTourDto) {
    let assignedAt: Date | null = null;

    if (dto.courierId) {
      const courier = await this.prisma.user.findUnique({ where: { id: dto.courierId } });
      if (!courier) throw new NotFoundException('Courier not found');
      if (courier.role !== UserRole.COURIER) throw new BadRequestException('User is not a courier');
      assignedAt = new Date();
    }

    const packages = await this.prisma.package.findMany({
      where: { id: { in: dto.packageIds } },
      select: { id: true, status: true },
    });

    if (packages.length !== dto.packageIds.length) {
      throw new BadRequestException('Some packageIds are invalid');
    }

    const existingStops = await this.prisma.tourStop.findMany({
      where: { packageId: { in: dto.packageIds } },
      select: { packageId: true },
    });
    if (existingStops.length > 0) {
      throw new BadRequestException(
        `Some packages are already assigned to a tour: ${existingStops.map(s => s.packageId).join(', ')}`,
      );
    }

    const notCreatable = packages.filter(p => p.status !== PackageStatus.CREATED);
    if (notCreatable.length > 0) {
      throw new BadRequestException(
        `Some packages are not in CREATED status: ${notCreatable.map(p => p.id).join(', ')}`,
      );
    }

    const tourDate = new Date(dto.date);

    const created = await this.prisma.$transaction(async (tx) => {
      const tour = await tx.tour.create({
        data: {
          date: tourDate,
          status: TourStatus.PLANNED,
          courierId: dto.courierId ?? null,
          assignedAt,
        },
      });

      await tx.tourStop.createMany({
        data: dto.packageIds.map((packageId, idx) => ({
          tourId: tour.id,
          packageId,
          sequence: idx + 1,
        })),
      });

      await tx.package.updateMany({
        where: { id: { in: dto.packageIds } },
        data: { status: PackageStatus.ASSIGNED },
      });

      return tx.tour.findUnique({
        where: { id: tour.id },
        include: this.tourInclude,
      });
    });

    return created;
  }

  async findAll(filters?: { date?: string; status?: TourStatus; courierId?: string }) {
    const where: any = {};

    if (filters?.status) where.status = filters.status;
    if (filters?.courierId) where.courierId = filters.courierId;

    if (filters?.date) {
      const start = new Date(`${filters.date}T00:00:00.000Z`);
      const end = new Date(`${filters.date}T23:59:59.999Z`);
      where.date = { gte: start, lte: end };
    }

    return this.prisma.tour.findMany({
      where,
      orderBy: { date: 'asc' },
      include: this.tourInclude,
    });
  }

  async findOne(id: string) {
    const tour = await this.prisma.tour.findUnique({
      where: { id },
      include: this.tourInclude,
    });
    if (!tour) throw new NotFoundException('Tour not found');
    return tour;
  }

  async update(id: string, dto: UpdateTourDto) {
    const existing = await this.prisma.tour.findUnique({ where: { id } });
    if (!existing) throw new NotFoundException('Tour not found');

    if (dto.courierId) {
      const courier = await this.prisma.user.findUnique({ where: { id: dto.courierId } });
      if (!courier) throw new NotFoundException('Courier not found');
      if (courier.role !== UserRole.COURIER) throw new BadRequestException('User is not a courier');
    }

    const data: any = { ...dto };
    if (dto.date) data.date = new Date(dto.date);

    if (dto.courierId && !existing.courierId) data.assignedAt = new Date();

    const updated = await this.prisma.tour.update({
      where: { id },
      data,
      include: this.tourInclude,
    });

    return updated;
  }

  async remove(id: string) {
    const tour = await this.prisma.tour.findUnique({
      where: { id },
      include: { stops: { select: { packageId: true } } },
    });
    if (!tour) throw new NotFoundException('Tour not found');

    const packageIds = tour.stops.map(s => s.packageId);

    return this.prisma.$transaction(async (tx) => {
      await tx.tourStop.deleteMany({ where: { tourId: id } });

      if (packageIds.length > 0) {
        await tx.package.updateMany({
          where: { id: { in: packageIds } },
          data: { status: PackageStatus.CREATED },
        });
      }

      return tx.tour.delete({ where: { id } });
    });
  }

  async getToursByCourierId(courierId: string) {
    const courier = await this.prisma.user.findUnique({ where: { id: courierId } });
    if (!courier) throw new NotFoundException('Courier not found');

    return this.prisma.tour.findMany({
      where: { courierId },
      orderBy: { date: 'asc' },
      include: this.tourInclude,
    });
  }

  async assignCourier(tourId: string, courierId: string) {
    const tour = await this.prisma.tour.findUnique({ where: { id: tourId } });
    if (!tour) throw new NotFoundException('Tour not found');

    const courier = await this.prisma.user.findUnique({ where: { id: courierId } });
    if (!courier) throw new NotFoundException('Courier not found');
    if (courier.role !== UserRole.COURIER) throw new BadRequestException('User is not a courier');

    return this.prisma.tour.update({
      where: { id: tourId },
      data: {
        courierId,
        assignedAt: new Date(),
      },
      include: this.tourInclude,
    });
  }

  async unassignCourier(tourId: string) {
    const tour = await this.prisma.tour.findUnique({ where: { id: tourId } });
    if (!tour) throw new NotFoundException('Tour not found');

    return this.prisma.tour.update({
      where: { id: tourId },
      data: {
        courierId: null,
        assignedAt: null,
      },
      include: this.tourInclude,
    });
  }
}
