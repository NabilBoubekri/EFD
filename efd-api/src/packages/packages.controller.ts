import { Controller, Get, Post, Body, Patch, Param, Delete, UseGuards } from '@nestjs/common';
import { PackagesService } from './packages.service';
import { CreatePackageDto } from './dto/create-package.dto';
import { UpdatePackageDto } from './dto/update-package.dto';
import { JwtAuthGuard } from 'src/auth/guards/jwt-auth.guard';
import { RolesGuard } from 'src/auth/guards/roles.guard';
import { Roles } from 'src/auth/decorators/roles.decorator';
import { UserRole } from 'src/common/enums/user-role.enum';

@Controller('packages')
@UseGuards(JwtAuthGuard, RolesGuard)
export class PackagesController {
  constructor(private readonly packagesService: PackagesService) {}

  @Roles(UserRole.ADMIN)
  @Post()
  create(@Body() createPackageDto: CreatePackageDto) {
    return this.packagesService.create(createPackageDto);
  }

  @Roles(UserRole.ADMIN)
  @Get()
  findAll() {
    return this.packagesService.findAll();
  }

  @Roles(UserRole.ADMIN)
  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.packagesService.findOne(id);
  }

  @Roles(UserRole.ADMIN)
  @Patch(':id')
  update(@Param('id') id: string, @Body() updatePackageDto: UpdatePackageDto) {
    return this.packagesService.update(id, updatePackageDto);
  }

  @Roles(UserRole.ADMIN)
  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.packagesService.remove(id);
import { Controller, Get, Post, Body, Patch, Param, Delete } from '@nestjs/common'
import { PackagesService } from './packages.service'
import { CreatePackageDto } from './dto/create-package.dto'
import { UpdatePackageDto } from './dto/update-package.dto'
import { DeliverPackageDto } from './dto/deliver-packages.dto'

@Controller('packages')
export class PackagesController {
  constructor(private readonly packagesService: PackagesService) {}

  @Post()
  create(@Body() dto: CreatePackageDto) {
    return this.packagesService.create(dto)
  }

  @Get()
  findAll() {
    return this.packagesService.findAll()
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.packagesService.findById(id)
  }

  @Get('tracking/:trackingId')
  findByTracking(@Param('trackingId') trackingId: string) {
    return this.packagesService.findByTracking(trackingId)
  }

  @Patch(':id')
  update(@Param('id') id: string, @Body() dto: UpdatePackageDto) {
    return this.packagesService.update(id, dto)
  }

  @Patch('tracking/:trackingId/deliver')
  deliver(
    @Param('trackingId') trackingId: string,
    @Body() dto: DeliverPackageDto
  ) {
    return this.packagesService.deliver(trackingId, dto)
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.packagesService.remove(id)
  }
}
