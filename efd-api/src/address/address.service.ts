import { Injectable, NotFoundException } from '@nestjs/common';
import { PrismaService } from 'src/prisma/prisma.service';
import { CreateAddressDto } from './dto/create-address.dto';
import { UpdateAddressDto } from './dto/update-address.dto';

@Injectable()
export class AddressService {
  constructor(private readonly prisma: PrismaService) {}

  async create(createAddressDto: CreateAddressDto) {
    return await this.prisma.address.create({ data: createAddressDto });
  }

  async update(id: string, updateAddressDto: UpdateAddressDto) {
    const address = await this.prisma.address.findUnique({ where: { id: id } });
    if (!address) {
      throw new NotFoundException('Address not found');
    }
    return await this.prisma.address.update({
      where: { id: id },
      data: updateAddressDto,
    });
  }

  async remove(id: string) {
    const address = await this.prisma.address.findUnique({ where: { id: id } });
    if (!address) {
      throw new NotFoundException('Address not found');
    }
    return await this.prisma.address.delete({ where: { id: id } });
  }

  async findOne(id: string) {
    return await this.prisma.address.findUnique({ where: { id: id } });
  }

  async findAll() {
    return await this.prisma.address.findMany();
  }

  async findByTourId(tourId: string) {
    await this.prisma.address.findMany({
      where: {
        OR: [
          { pickupFor: { some: { tourStop: { is: { tourId: tourId } } } } },
          { deliveryFor: { some: { tourStop: { is: { tourId: tourId } } } } },
        ],
      },
      distinct: ['id'],
    });
  }
}
