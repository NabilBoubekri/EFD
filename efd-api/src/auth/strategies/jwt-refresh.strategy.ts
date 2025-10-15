import { Injectable, UnauthorizedException } from "@nestjs/common";
import { PassportStrategy } from "@nestjs/passport";
import { UserRole } from "@prisma/client";
import { ExtractJwt, Strategy } from "passport-jwt";

@Injectable()
export class JwtRefreshStrategy extends PassportStrategy(Strategy, "jwt-refresh"){
    constructor(){
        super({
            jwtFromRequest: ExtractJwt.fromAuthHeaderAsBearerToken(),
            secretOrKey: process.env.JWT_REFRESH_SECRET,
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