import { Module } from '@nestjs/common';

import { BiteshipController } from './biteship.controller';
import { BiteshipService } from './biteship.service';
import { AuditModule } from '../audit/audit.module';

@Module({
  imports: [AuditModule],
  controllers: [BiteshipController],
  providers: [BiteshipService],
})
export class BiteshipModule {}
