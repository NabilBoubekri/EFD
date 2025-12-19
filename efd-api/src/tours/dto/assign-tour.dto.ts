import { IsString } from 'class-validator';

export class AssignTourDto {
  @IsString()
  courierId: string;
}