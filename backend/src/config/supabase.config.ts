import { Global, Injectable, Module } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { createClient, SupabaseClient } from '@supabase/supabase-js';

@Injectable()
export class SupabaseService {
  private readonly _adminClient: SupabaseClient;
  private readonly _anonClient: SupabaseClient;

  constructor(private cfg: ConfigService) {
    const url = this.cfg.getOrThrow<string>('SUPABASE_URL');
    const serviceRoleKey = this.cfg.getOrThrow<string>('SUPABASE_SERVICE_ROLE_KEY');
    const anonKey = this.cfg.getOrThrow<string>('SUPABASE_ANON_KEY');
    const authOpts = { autoRefreshToken: false, persistSession: false };
    this._adminClient = createClient(url, serviceRoleKey, { auth: authOpts });
    this._anonClient = createClient(url, anonKey, { auth: authOpts });
  }

  get adminClient(): SupabaseClient {
    return this._adminClient;
  }

  get anonClient(): SupabaseClient {
    return this._anonClient;
  }
}

@Global()
@Module({
  providers: [SupabaseService],
  exports: [SupabaseService],
})
export class SupabaseModule {}
