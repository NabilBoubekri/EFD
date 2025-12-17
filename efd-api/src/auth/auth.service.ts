import { ConflictException, Injectable, UnauthorizedException } from '@nestjs/common';
import { CreateAuthDto } from './dto/create-auth.dto';
import { UpdateAuthDto } from './dto/update-auth.dto';
import { JwtService, JwtSignOptions } from '@nestjs/jwt';
import { UsersService } from 'src/users/users.service';
import { CreateUserDto } from 'src/users/dto/create-user.dto';
import * as bcrypt from 'bcrypt';
import { LoginUserDto } from 'src/users/dto/login-user.dto';
import { UserRole } from '@prisma/client';

type Tokens = { accessToken: string; refreshToken: string };

@Injectable()
export class AuthService {

  constructor(
    private users: UsersService,
    private jwt: JwtService
  ) {}

  async register(createAuthDto: CreateUserDto) {
    const existingUser = await this.users.findByEmail(createAuthDto.email);
    if (existingUser) {
      throw new ConflictException('User with this email already exists');
    }

    const salt = await bcrypt.genSalt(10);
    const passwordHash = await bcrypt.hash(createAuthDto.password, salt);
    const user = await this.users.create({
      email: createAuthDto.email,
      passwordHash,
      role: createAuthDto.role
    });
    const tokens = await this.signTokens(user.id, user.email, user.role);
    await this.users.updateRefreshHash(user.id, tokens.refreshToken);
    return tokens;
  }

  async login(createAuthDto: LoginUserDto) {
    const user = await this.users.findByEmail(createAuthDto.email);
    if (!user) throw new UnauthorizedException('Invalid credentials');

    const ok = await bcrypt.compare(createAuthDto.password, user.passwordHash);
    if (!ok) throw new UnauthorizedException('Invalid credentials');

    const tokens = await this.signTokens(user.id, user.email, user.role);
    await this.updateRefreshHash(user.id, tokens.refreshToken);

    return {
    access_token: tokens.accessToken,
    refresh_token: tokens.refreshToken,
    user: {
      id: user.id,
      email: user.email,
      role: user.role,
    },
  };
}

  async refresh(userId: string, refreshToken: string): Promise<Tokens> {
    const user = await this.users.findById(userId);
    if(!user || !user.refreshTokenHash) throw new UnauthorizedException();

    const matches = await bcrypt.compare(refreshToken, user.refreshTokenHash);
    if(!matches) throw new UnauthorizedException();
    
    const tokens = await this.signTokens(user.id, user.email, user.role);
    await this.updateRefreshHash(user.id, tokens.refreshToken);
    return tokens;
  }

  async logout(userId: string) {
    await this.users.clearRefreshHash(userId);
    return { ok: true };
  }

  async findAll() {
    return this.users.findAll();
  }

  private async signTokens(userId: string, email: string, role: UserRole): Promise<Tokens>{
    const payload = { sub: userId, email, role };

    const accessExpiresIn = (process.env.JWT_EXPIRES_IN ?? '15m') as JwtSignOptions['expiresIn'];
    const refreshExpiresIn = (process.env.JWT_REFRESH_EXPIRES_IN ?? '7d') as JwtSignOptions['expiresIn'];


    const accessToken = await this.jwt.signAsync(payload, {
      secret: process.env.JWT_SECRET,
      expiresIn: accessExpiresIn,
    });

    const refreshToken = await this.jwt.signAsync(payload, {
      secret: process.env.JWT_REFRESH_SECRET,
      expiresIn: refreshExpiresIn,
    });

    return { accessToken, refreshToken };
  }

  private async updateRefreshHash(userId: string, refreshToken: string) {
    const salt = await bcrypt.genSalt(10);
    const refreshTokenHash = await bcrypt.hash(refreshToken, salt);
    await this.users.updateRefreshHash(userId, refreshTokenHash);
  }
}
