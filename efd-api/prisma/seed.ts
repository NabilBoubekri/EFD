import { PrismaClient, PackageStatus, TourStatus, UserRole } from '@prisma/client'

const prisma = new PrismaClient()

async function main() {

  // 1. Courier
  const courier = await prisma.user.create({
    data: {
      email: 'livreur@efd.com',
      passwordHash: 'hashed',
      role: UserRole.COURIER
    }
  })

  // 2. Tour du jour
  const tour = await prisma.tour.create({
    data: {
      date: new Date(),
      status: TourStatus.IN_PROGRESS,
      courierId: courier.id
    }
  })

  const packages = [
    {
      trackingId: 'COL-2024-001',
      street: '10 Rue de Rivoli',
      city: 'Paris',
      postalCode: '75004',
      lat: 48.85553,
      lng: 2.36096
    },
    {
      trackingId: 'COL-2024-002',
      street: '45 Avenue des Champs-Élysées',
      city: 'Paris',
      postalCode: '75008',
      lat: 48.86979,
      lng: 2.30738
    },
    {
      trackingId: 'COL-2024-003',
      street: '5 Rue Soufflot',
      city: 'Paris',
      postalCode: '75005',
      lat: 48.84622,
      lng: 2.34641
    },
    {
      trackingId: 'COL-2024-004',
      street: '18 Rue Oberkampf',
      city: 'Paris',
      postalCode: '75011',
      lat: 48.86413,
      lng: 2.38007
    },
    {
      trackingId: 'COL-2024-005',
      street: '72 Rue de Belleville',
      city: 'Paris',
      postalCode: '75020',
      lat: 48.87227,
      lng: 2.39299
    }
  ]

  let sequence = 1

  for (const p of packages) {
    const address = await prisma.address.create({
      data: {
        street: p.street,
        city: p.city,
        postalCode: p.postalCode,
        country: 'FR',
        lat: p.lat,
        lng: p.lng
      }
    })

    const pkg = await prisma.package.create({
      data: {
        trackingId: p.trackingId,
        status: PackageStatus.OUT_FOR_DELIVERY,
        pickupAddressId: address.id,
        deliveryAddressId: address.id
      }
    })

    await prisma.tourStop.create({
      data: {
        tourId: tour.id,
        packageId: pkg.id,
        sequence
      }
    })

    sequence++
  }
}

main()
  .catch(e => {
    console.error(e)
    process.exit(1)
  })
  .finally(async () => {
    await prisma.$disconnect()
  })
