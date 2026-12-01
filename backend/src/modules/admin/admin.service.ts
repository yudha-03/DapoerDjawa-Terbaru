import { ConflictException, Injectable, InternalServerErrorException, Logger } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';

import { SupabaseService } from '../../config/supabase.config';
import { ADMIN_TERMINAL_STATUSES, CurrentUserPayload } from '../../types';
import { restorePromoUsage } from '../../common/utils/promo.util';
import { AuditService } from '../audit/audit.service';

const ADMIN_FIELDS = 'id_user, nama_user, no_hp, alamat, created_at, role, email';

@Injectable()
export class AdminService {
  private readonly logger = new Logger(AdminService.name);

  constructor(
    private supabaseService: SupabaseService,
    private configService: ConfigService,
    private auditService: AuditService,
  ) {}

  async getAdminUsers() {
    const { data, error } = await this.supabaseService.adminClient
      .from('users')
      .select(ADMIN_FIELDS)
      .in('role', ['admin', 'owner'])
      .order('created_at', { ascending: false });
    if (error) throw new InternalServerErrorException(error?.message || 'Database error');
    return { data: data ?? [] };
  }

  async inviteAdmin(
    email: string,
    namaUser: string,
    noHp: string | null,
    alamat: string | null,
    frontendUrl: string,
    caller?: CurrentUserPayload,
  ) {
    const supabaseAdmin = this.supabaseService.adminClient;
    const finalNama = namaUser || email.split('@')[0];
    const inviteRedirectUrl = `${frontendUrl}/invite`;

    const { data: existingProfile, error: profileError } = await supabaseAdmin
      .from('users')
      .select('id_user, email, role')
      .ilike('email', email)
      .maybeSingle();
    if (profileError) throw new InternalServerErrorException(profileError?.message || 'Failed to create profile');

    if (existingProfile) {
      if (existingProfile.role === 'admin' || existingProfile.role === 'owner') {
        throw new ConflictException(`User dengan email tersebut sudah terdaftar dengan role ${existingProfile.role}.`);
      }
      // Only update role — keep existing user's name, phone, address
      const { data: userData, error: userError } = await supabaseAdmin
        .from('users')
        .update({ role: 'admin' })
        .ilike('email', email)
        .select(ADMIN_FIELDS)
        .single();
      if (userError) throw new InternalServerErrorException(userError?.message || 'Database error');
      if (caller) {
        this.auditService.log({
          user_id: caller.id, user_email: caller.email, user_role: caller.role,
          action: 'create_admin', entity_type: 'admin', entity_id: existingProfile.id_user,
          details: { email, promoted: true },
        });
      }
      return {
        success: true,
        message: `Akun "${userData.nama_user}" berhasil di-upgrade menjadi Admin.`,
        data: userData,
        promoted: true,
        redirectTo: null,
      };
    }

    // Look up auth user by email directly (no need to load ALL users)
    let authUserId: string | null = null;
    {
      const { data: lookupData, error: lookupError } = await supabaseAdmin
        .from('users')
        .select('id_user')
        .eq('email', email)
        .maybeSingle();
      if (lookupError) {
        this.logger.warn(`User lookup by email failed: ${lookupError.message}`);
      }
      authUserId = lookupData?.id_user ?? null;
    }

    const invitationMetadata = { nama_user: finalNama, role: 'admin', invitation_type: 'admin_invitation' };

    if (!authUserId) {
      const { data: invited, error: inviteError } = await supabaseAdmin.auth.admin.inviteUserByEmail(email, {
        redirectTo: inviteRedirectUrl,
        data: invitationMetadata,
      });
      if (inviteError || !invited.user) throw new InternalServerErrorException(inviteError?.message || 'Failed to send invitation');
      authUserId = invited.user.id;
    } else {
      const { error: updateError } = await supabaseAdmin.auth.admin.updateUserById(authUserId, {
        user_metadata: invitationMetadata,
      });
      if (updateError) throw new InternalServerErrorException(updateError?.message || 'Database error');
    }

    const { data: userData, error: userError } = await supabaseAdmin
      .from('users')
      .upsert(
        { id_user: authUserId, nama_user: finalNama, no_hp: noHp, alamat, role: 'admin', email },
        { onConflict: 'id_user' },
      )
      .select(ADMIN_FIELDS)
      .single();
    if (userError) throw new InternalServerErrorException(userError?.message || 'Database error');

    if (caller) {
      this.auditService.log({
        user_id: caller.id, user_email: caller.email, user_role: caller.role,
        action: 'create_admin', entity_type: 'admin', entity_id: authUserId!,
        details: { email, invited: true },
      });
    }

    return {
      success: true,
      message: 'Invitation admin berhasil dibuat.',
      data: userData,
      redirectTo: inviteRedirectUrl,
    };
  }

  async updateAdminName(userId: string, name: string) {
    const { data, error } = await this.supabaseService.adminClient
      .from('users')
      .update({ nama_user: name })
      .eq('id_user', userId)
      .in('role', ['admin', 'owner'])
      .select(ADMIN_FIELDS)
      .single();
    if (error) {
      this.logger.error('Failed to update admin name:', error.message);
      throw new ConflictException('Gagal memperbarui nama admin');
    }
    return { success: true, data };
  }

  async getAllOrders(page = 1, limit = 20, status?: string, search?: string) {
    const safePage = Math.max(1, page);
    const safeLimit = Math.min(100, Math.max(1, limit));
    const offset = (safePage - 1) * safeLimit;

    let query = this.supabaseService.adminClient
      .from('orders')
      .select(`
        id, invoice_number, user_id, status, subtotal, discount,
        shipping_cost, grand_total, shipping_courier, shipping_address,
        customer_name, customer_phone, shipping_city, shipping_postal_code,
        payment_method, promo_code, tracking_number, biteship_order_id,
        created_at, customer_note,
        order_items (
          id,
          qty,
          price,
          product_name,
          ukuran,
          produk_varian (
            img
          )
        )
      `, { count: 'exact' })
      .order('created_at', { ascending: false })
      .range(offset, offset + safeLimit - 1);

    if (status?.trim()) {
      query = query.eq('status', status.trim());
    }

    if (search?.trim()) {
      const safeSearch = search.trim().replace(/[,()]/g, ' ').replace(/[%_\\]/g, '\\$&');
      query = query.or(
        `customer_name.ilike.%${safeSearch}%,invoice_number.ilike.%${safeSearch}%,customer_phone.ilike.%${safeSearch}%`,
      );
    }

    const { data, error, count } = await query;
    if (error) throw new InternalServerErrorException(error?.message || 'Database error');
    return {
      success: true,
      data: data ?? [],
      pagination: {
        page: safePage,
        limit: safeLimit,
        total: count || 0,
        totalPages: Math.ceil((count || 0) / safeLimit),
      },
    };
  }

  private static readonly VALID_STATUSES = ['pending', 'paid', 'shipped', 'delivered', 'cancelled', 'refunded', 'returned', 'cancel_requested'];
  private static readonly TERMINAL_STATUSES = ADMIN_TERMINAL_STATUSES as readonly string[];
  private static readonly CANCELLABLE_STATUSES = ['pending', 'paid', 'cancel_requested'];
  private static readonly VALID_TRANSITIONS: Record<string, string[]> = {
    draft: ['pending', 'cancelled'],
    pending: ['paid', 'cancelled'],
    paid: ['shipped', 'cancelled', 'refunded', 'cancel_requested'],
    cancel_requested: ['paid', 'cancelled', 'refunded'],
    shipped: ['delivered'],
  };

  /**
   * Update an order's status with transition validation, stock restoration on cancel/refund, and promo rollback.
   * @param orderId - Order UUID to update
   * @param newStatus - Target status (must be a valid transition from current status)
   * @returns Object with success flag and updated order data
   */
  async updateOrderStatus(orderId: string, newStatus: string, caller?: CurrentUserPayload) {
    const status = newStatus.toLowerCase();
    if (!AdminService.VALID_STATUSES.includes(status)) {
      throw new ConflictException(`Status "${newStatus}" tidak valid. Status yang diizinkan: ${AdminService.VALID_STATUSES.join(', ')}`);
    }

    const supabase = this.supabaseService.adminClient;

    // Ambil order saat ini untuk validasi transisi
    const { data: currentOrder, error: fetchError } = await supabase
      .from('orders')
      .select('id, status, promo_code, discount')
      .eq('id', orderId)
      .single();
    if (fetchError || !currentOrder) {
      throw new ConflictException('Pesanan tidak ditemukan');
    }

    const currentStatus = currentOrder.status.toLowerCase();

    // Tidak bisa mengubah order yang sudah terminal
    if (AdminService.TERMINAL_STATUSES.includes(currentStatus)) {
      throw new ConflictException(`Pesanan sudah berstatus "${currentStatus}" dan tidak dapat diubah.`);
    }

    // Validasi transisi status yang diizinkan
    const allowedNext = AdminService.VALID_TRANSITIONS[currentStatus];
    if (allowedNext && !allowedNext.includes(status)) {
      throw new ConflictException(
        `Pesanan dengan status "${currentStatus}" tidak dapat diubah ke "${status}". Status yang diizinkan: ${allowedNext.join(', ')}`,
      );
    }

    // 1. Update status FIRST (atomic lock)
    const { data, error } = await supabase
      .from('orders')
      .update({ status })
      .eq('id', orderId)
      .eq('status', currentStatus)
      .select('id, status')
      .single();
    if (error || !data) {
      throw new ConflictException('Gagal mengubah status pesanan (status sudah berubah oleh operasi lain)');
    }

    // 2. THEN restore stock on cancel/refund
    if (['cancelled', 'refunded'].includes(status) && ['draft', 'pending', 'paid', 'cancel_requested'].includes(currentStatus)) {
      const restoreRpc = ['paid', 'cancel_requested'].includes(currentStatus) ? 'increment_stock' : 'restore_stock';
      try {
        const { data: items } = await supabase
          .from('order_items')
          .select('variant_id, qty')
          .eq('order_id', orderId);
        if (items?.length) {
          const results = await Promise.all(
            items.map((item) =>
              supabase.rpc(restoreRpc, {
                p_variant_id: item.variant_id,
                p_qty: item.qty,
              }),
            ),
          );
          const failedRpc = results.find((r) => r.error);
          if (failedRpc) {
            this.logger.error('Failed to restore stock, rolling back status:', failedRpc.error);
            // Rollback status
            await supabase.from('orders').update({ status: currentStatus }).eq('id', orderId);
            throw new InternalServerErrorException('Gagal mengembalikan stok, status dikembalikan');
          }
          this.logger.log(`Stock restored (${restoreRpc}) for cancelled order ${orderId}`);
        }
      } catch (err) {
        if (err instanceof InternalServerErrorException) throw err;
        this.logger.error('Failed to restore stock:', err);
        await supabase.from('orders').update({ status: currentStatus }).eq('id', orderId);
        throw new InternalServerErrorException('Gagal mengembalikan stok, status dikembalikan');
      }
    }

    // 3. Restore promo usage (non-blocking)
    if (['cancelled', 'refunded'].includes(status) && currentOrder.promo_code && Number(currentOrder.discount) > 0) {
      await restorePromoUsage(supabase, currentOrder.promo_code);
      this.logger.log(`Promo usage restored for code ${currentOrder.promo_code} (order ${orderId})`);
    }

    // 4. Audit log
    if (caller) {
      this.auditService.log({
        user_id: caller.id,
        user_email: caller.email,
        user_role: caller.role,
        action: 'update_order_status',
        entity_type: 'order',
        entity_id: orderId,
        details: { from: currentStatus, to: status },
      });
    }

    return { success: true, order: data };
  }

  async changeUserRole(userId: string, newRole: string, caller: CurrentUserPayload) {
    if (userId === caller.id) {
      throw new ConflictException('Tidak dapat mengubah role sendiri.');
    }
    if (!['admin', 'user'].includes(newRole)) {
      throw new ConflictException('Role tidak valid.');
    }
    const { data, error } = await this.supabaseService.adminClient
      .from('users')
      .update({ role: newRole })
      .eq('id_user', userId)
      .eq('role', 'admin')
      .select('id_user, role')
      .single();
    if (error) {
      this.logger.error('Failed to change user role:', error.message);
      throw new ConflictException('Gagal mengubah role');
    }

    this.auditService.log({
      user_id: caller.id, user_email: caller.email, user_role: caller.role,
      action: newRole === 'user' ? 'delete_admin' : 'create_admin',
      entity_type: 'admin', entity_id: userId,
      details: { newRole },
    });

    return { success: true, user: data };
  }
}
