import { Injectable, NotFoundException } from '@nestjs/common';
import { CreateTourDto } from './dto/create-tour.dto';
import { UpdateTourDto } from './dto/update-tour.dto';
import { PrismaService } from 'src/prisma/prisma.service';

@Injectable()
export class ToursService {
  constructor(private readonly prisma: PrismaService) {}

  async create(createTourDto: CreateTourDto) {
    // if (typeof createTourDto.date === 'string'){
    //   createTourDto.date = this.toUtcMidnight(createTourDto.date);
    // }
    return await this.prisma.tour.create({ data: createTourDto});
  }

  async findAll() {
    return await this.prisma.tour.findMany();
  }

  async findOne(id: string) {
    return await this.prisma.tour.findUnique({ where: { id: id } });
  }

  async update(id: string, updateTourDto: UpdateTourDto) {
    const tour = await this.prisma.tour.findUnique({ where: { id: id } });
    if (!tour) {
      throw new NotFoundException('Tour not found');
    }
    if (updateTourDto.courierId) {
      const courier = await this.prisma.user.findUnique({ where: { id: updateTourDto.courierId } });
      if (!courier) {
        throw new NotFoundException('Courier not found');
      }
    }
    return await this.prisma.tour.update({
      where: { id: id },
      data: updateTourDto,
    });
  }

  async remove(id: string) {
    const tour = await this.prisma.tour.findUnique({ where: { id: id } });
    if (!tour) {
      throw new NotFoundException('Tour not found');
    }
    return await this.prisma.tour.delete({ where: { id: id } });
  }

  async getToursByCourierId(courierId: string) {
    const courier = await this.prisma.user.findUnique({
      where: { id: courierId },
    });
    if (!courier) {
      throw new NotFoundException('Courier not found');
    }
    return await this.prisma.tour.findMany({ where: { courierId: courierId } });
  }

    // private toUtcMidnight(date: string): Date {
    //   return date.includes('T') ? new Date(date) : new Date(`${date}T00:00:00.000Z`);
    // }
}
