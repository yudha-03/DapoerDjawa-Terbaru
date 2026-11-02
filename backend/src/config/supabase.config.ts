import { Global, Injectable, Module } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { createClient, SupabaseClient } from '@supabase/supabase-js';

@Injectable()
export class SupabaseService {
  private readonly _adminClient: SupabaseClient;

  constructor(private cfg: ConfigService) {
    const url = this.cfg.getOrThrow<string>('SUPABASE_URL');
    const serviceRoleKey = this.cfg.getOrThrow<string>('SUPABASE_SERVICE_ROLE_KEY');
    const authOpts = { autoRefreshToken: false, persistSession: false };
    this._adminClient = createClient(url, serviceRoleKey, { auth: authOpts });
  }

  get adminClient(): SupabaseClient {
    return this._adminClient;
  }
}

@Global()
@Module({
  providers: [SupabaseService],
  exports: [SupabaseService],
})
export class SupabaseModule {}
