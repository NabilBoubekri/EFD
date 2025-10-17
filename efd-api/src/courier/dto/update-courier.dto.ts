import { IsEmail, IsString } from 'class-validator';

export class UpdateCourierDto {
    @IsEmail()
    email: string;
}
