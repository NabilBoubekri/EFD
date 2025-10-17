import { Injectable, NotFoundException } from '@nestjs/common';
import { CreateCourierDto } from './dto/create-courier.dto';
import { UpdateCourierDto } from './dto/update-courier.dto';
import { PrismaService } from 'src/prisma/prisma.service';
import { UserRole } from 'src/common/enums/user-role.enum';
import { AuthService } from 'src/auth/auth.service';

@Injectable()
export class CourierService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly authService: AuthService,
  ) {}

  async create(createCourierDto: CreateCourierDto) {
    return await this.authService.register({ ...createCourierDto, role: UserRole.COURIER})
  }

  async findAll() {
    return await this.prisma.user.findMany({ where: { role: UserRole.COURIER } });
  }

  async findOne(id: string) {
    return await this.prisma.user.findUnique({ where: { id: id } });
  }

  async update(id: string, updateCourierDto: UpdateCourierDto) {
    const user = await this.prisma.user.findUnique({ where: { id: id } });
    if (!user) {
      throw new NotFoundException('User not found');
    }
    return this.prisma.user.update({
      where: { id: id },
      data: { email: updateCourierDto.email },
    });
  }

  async remove(id: string) {
    const user = await this.prisma.user.findUnique({ where: { id: id } });
    if (!user) {
      throw new NotFoundException('User not found');
    }
    else {
      console.log('User found:', JSON.stringify(user));
    }
    console.log('Deleting user with id:', id);
    return this.prisma.user.delete({ where: { id: id } });
  }
}
