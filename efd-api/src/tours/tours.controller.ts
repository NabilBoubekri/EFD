import { Controller, Get, Post, Body, Patch, Param, Delete, UseGuards, Req } from '@nestjs/common';
import { ToursService } from './tours.service';
import { CreateTourDto } from './dto/create-tour.dto';
import { UpdateTourDto } from './dto/update-tour.dto';
import { JwtAuthGuard } from 'src/auth/guards/jwt-auth.guard';
import { RolesGuard } from 'src/auth/guards/roles.guard';
import { Roles } from 'src/auth/decorators/roles.decorator';
import { UserRole } from 'src/common/enums/user-role.enum';

@UseGuards(JwtAuthGuard, RolesGuard)
@Controller('tours')
export class ToursController {
  constructor(private readonly toursService: ToursService) {}

  @Roles(UserRole.ADMIN)
  @Post()
  create(@Body() createTourDto: CreateTourDto) {
    return this.toursService.create(createTourDto);
  }

  @Roles(UserRole.ADMIN)
  @Get()
  findAll() {
    return this.toursService.findAll();
  }

  @Roles(UserRole.COURIER)
  @Get('me')
  getMyTours(@Req() req: any) {
    return this.toursService.getToursByCourierId(req.user.userId);
  }

  @Roles(UserRole.ADMIN)
  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.toursService.findOne(id);
  }

  @Roles(UserRole.ADMIN)
  @Patch(':id')
  update(@Param('id') id: string, @Body() updateTourDto: UpdateTourDto) {
    return this.toursService.update(id, updateTourDto);
  }

  @Roles(UserRole.ADMIN)
  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.toursService.remove(id);
  }

  @Roles(UserRole.ADMIN)
  @Get('courier/:courierId')
  getByCourierId(@Param('courierId') courierId: string) {
    return this.toursService.getToursByCourierId(courierId);
  }
}
