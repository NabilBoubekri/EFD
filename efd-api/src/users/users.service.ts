import { Injectable } from '@nestjs/common';
import { PrismaService } from 'src/prisma/prisma.service';
import { UserRole } from 'src/common/enums/user-role.enum';

@Injectable()
export class UsersService {
    constructor(private prisma: PrismaService) {}

    findByEmail(email: string) {
        return this.prisma.user.findUnique({ where: { email } });
    }
    
    findById(id: string) {
        return this.prisma.user.findUnique({ where: { id } });
    }

    findAll() {
        return this.prisma.user.findMany();
    }
    
    create(data: { email: string; passwordHash: string; role: UserRole }) {
        return this.prisma.user.create({
            data: {
                email: data.email,
                passwordHash: data.passwordHash,
                role: data.role
            }
        });
    }

    updateRefreshHash(userId: string, refreshTokenHash: string){
        return this.prisma.user.update({
            where: { id: userId },
            data: { refreshTokenHash }
        });
    }

    clearRefreshHash(userId: string){
        return this.prisma.user.update({
            where: { id: userId },
            data: { refreshTokenHash: null }
        });
    }
}