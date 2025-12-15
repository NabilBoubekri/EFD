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
