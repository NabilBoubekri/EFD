import { Controller, Get, Post, Body, Patch, Param, Delete, UseGuards, Req, Query } from '@nestjs/common';
import { PackagesService } from './packages.service';
import { CreatePackageDto } from './dto/create-package.dto';
import { UpdatePackageDto } from './dto/update-package.dto';
import { JwtAuthGuard } from 'src/auth/guards/jwt-auth.guard';
import { RolesGuard } from 'src/auth/guards/roles.guard';
import { Roles } from 'src/auth/decorators/roles.decorator';
import { UserRole } from 'src/common/enums/user-role.enum';
import { DeliverPackageDto } from './dto/deliver-packages.dto'
import { PackageStatus } from 'src/common/enums/package-status.enum';

@Controller('packages')
@UseGuards(JwtAuthGuard, RolesGuard)
export class PackagesController {
  constructor(private readonly packagesService: PackagesService) {}

  @Roles(UserRole.ADMIN, UserRole.CLIENT)
  @Post()
  create(@Body() createPackageDto: CreatePackageDto, @Req() req: any) {
    return this.packagesService.create(createPackageDto, req.user.userId);
  }

  @Roles(UserRole.ADMIN)
  @Get()
  findAll(@Query('status') status?: PackageStatus) {
    return this.packagesService.findAll({ status });
  }

  @Roles(UserRole.CLIENT)
  @Get('me')
  findAllForClient(@Req() req: any) {
    return this.packagesService.findAllForClient(req.user.userId);
  }

  @Roles(UserRole.ADMIN)
  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.packagesService.findOne(id);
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
