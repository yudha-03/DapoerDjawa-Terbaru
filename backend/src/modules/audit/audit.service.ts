import { Injectable, Logger } from '@nestjs/common';

import { SupabaseService } from '../../config/supabase.config';

export interface AuditLogEntry {
  user_id: string;
  user_email: string;
  user_role: string;
  action: string;
  entity_type: string;
  entity_id?: string;
  details?: Record<string, unknown>;
}

@Injectable()
export class AuditService {
  private readonly logger = new Logger(AuditService.name);

  constructor(private readonly supabaseService: SupabaseService) {}

  /** Fire-and-forget audit log - never throws, never blocks the caller */
  async log(entry: AuditLogEntry): Promise<void> {
    try {
      const { error } = await this.supabaseService.adminClient
        .from('audit_logs')
        .insert({
          user_id: entry.user_id,
          user_email: entry.user_email,
          user_role: entry.user_role,
          action: entry.action,
          entity_type: entry.entity_type,
          entity_id: entry.entity_id || null,
          details: entry.details || {},
        });

      if (error) {
        this.logger.error(`Failed to write audit log: ${error.message}`);
      }
    } catch (err) {
      this.logger.error('Audit log write failed', err instanceof Error ? err.message : err);
    }
  }

  async getLogs(options: {
    page?: number;
    limit?: number;
    entity_type?: string;
  }) {
    const page = options.page || 1;
    const limit = Math.min(options.limit || 50, 100);
    const offset = (page - 1) * limit;

    let query = this.supabaseService.adminClient
      .from('audit_logs')
      .select('*', { count: 'exact' })
      .order('created_at', { ascending: false })
      .range(offset, offset + limit - 1);

    if (options.entity_type) {
      query = query.eq('entity_type', options.entity_type);
    }

    const { data, error, count } = await query;
    if (error) throw error;

    return {
      data: data || [],
      total: count || 0,
      page,
      limit,
      totalPages: Math.ceil((count || 0) / limit),
    };
  }
}
