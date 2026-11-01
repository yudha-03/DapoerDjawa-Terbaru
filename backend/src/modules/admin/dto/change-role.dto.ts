import { IsIn, IsString } from 'class-validator';

export class ChangeRoleDto {
  @IsString()
  @IsIn(['admin', 'user'], { message: 'Role harus "admin" atau "user".' })
  role!: string;
}
