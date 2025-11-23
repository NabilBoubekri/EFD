import { Injectable, UnauthorizedException } from "@nestjs/common";
import { ConfigService } from "@nestjs/config";
import { PassportStrategy } from "@nestjs/passport";
import { UserRole } from "@prisma/client";
import { ExtractJwt, Strategy } from "passport-jwt";

@Injectable()
export class JwtRefreshStrategy extends PassportStrategy(Strategy, "jwt-refresh"){
    constructor( config: ConfigService) {
        const secret = config.get<string>('JWT_REFRESH_SECRET');
        if (!secret) throw new Error('JWT_REFRESH_SECRET missing in .env');
        super({
            jwtFromRequest: ExtractJwt.fromAuthHeaderAsBearerToken(),
            secretOrKey: secret,
            passReqToCallback: true,
            ignoreExpiration: false,
        });
    }

    async validate(req: Request, payload: { sub: string; email: string, role: UserRole }) {
        const auth = req.headers['authorization'];
        if(!auth) throw new UnauthorizedException();
        const refreshToken = auth.replace(/Bearer\s+/i, '').trim();

        return { userId: payload.sub, email: payload.email, role: payload.role, refreshToken };
    }
}