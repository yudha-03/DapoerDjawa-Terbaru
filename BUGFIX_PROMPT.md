# BUGFIX PROMPT — DapoerDjawa

You are fixing 2 bugs in the DapoerDjawa e-commerce application. This is a Next.js (frontend) + NestJS (backend) + Supabase (database) stack.

---

## BUG-001: Midtrans finish_url Redirects to example.com [CRITICAL]

### Problem

After a successful payment through the Midtrans sandbox, if the user does NOT complete payment via the snap.js popup (e.g. they use a redirect-based payment method, or the popup closes unexpectedly), Midtrans redirects them to `https://example.com/success?order_id=...&status_code=200&transaction_status=capture` instead of back to DapoerDjawa.

This happens because the backend does NOT send `callbacks` in the Snap token request body. When no `finish_url` / `unfinish_url` / `error_url` is provided, Midtrans uses the default configured in the Midtrans Dashboard — which is currently set to `https://example.com/success`.

### Root Cause

File: `backend/src/modules/payment/payment.service.ts`, method `createSnapToken()` (line ~60-74)

The `fetch()` call to the Midtrans Snap API sends this body:

```json
{
  "transaction_details": { "order_id": "...", "gross_amount": 119000 },
  "customer_details": { "first_name": "...", "phone": "..." }
}
```

Missing: the `callbacks` object that tells Midtrans where to redirect the user after payment.

### What the Frontend Already Does

File: `frontend/app/(shop)/checkout/components/CheckoutClient.tsx` (line ~288-295)

The frontend already handles the happy path via `window.snap.pay(snapToken, { onSuccess, onPending, onError, onClose })` — these JS callbacks work when the snap.js popup stays open. But for redirect-based payment methods (bank transfer confirmation pages, some e-wallets), Midtrans does a full page redirect instead of calling the JS callback.

The order success page already exists at: `frontend/app/(shop)/order-success/page.tsx`
- Route: `/order-success?order_id=...`
- It reads `order_id` from query params, fetches the invoice number from Supabase, and shows a success confirmation.

### Fix Required

In `backend/src/modules/payment/payment.service.ts`, add `callbacks` to the Snap token request body:

```typescript
body: JSON.stringify({
  transaction_details: { order_id: String(orderId), gross_amount: grossAmount },
  customer_details: {
    first_name: order.customer_name ? String(order.customer_name) : undefined,
    phone: order.customer_phone ? String(order.customer_phone) : undefined,
  },
  callbacks: {
    finish: `${this.configService.get<string>('FRONTEND_URL', 'https://www.dapoerdjawa.my.id')}/order-success?order_id=${orderId}`,
  },
}),
```

### Additional Steps

1. Add `FRONTEND_URL` to `backend/.env.example`:
   ```
   # Frontend URL (for Midtrans redirect callbacks)
   FRONTEND_URL=https://www.dapoerdjawa.my.id
   ```

2. Add `FRONTEND_URL` to your actual `.env` (or Render environment variables):
   ```
   FRONTEND_URL=https://www.dapoerdjawa.my.id
   ```

3. The `callbacks.finish` URL in the Snap API accepts query parameters. Midtrans will also append its own params (`order_id`, `status_code`, `transaction_status`) to the URL. The `order-success` page already reads `order_id` from `searchParams`, so it will work with both:
   - JS popup callback: `router.push('/order-success?order_id=...')` (existing code)
   - Midtrans redirect: `https://www.dapoerdjawa.my.id/order-success?order_id=...&status_code=200&transaction_status=capture` (new fix)

4. Update the existing unit test in `backend/src/modules/payment/payment.service.spec.ts` to verify the callbacks field is included in the Snap API request body. Add `FRONTEND_URL` to the mock ConfigService:
   ```typescript
   get: jest.fn((key: string) => {
     if (key === 'MIDTRANS_IS_PRODUCTION') return 'false';
     if (key === 'FRONTEND_URL') return 'https://www.dapoerdjawa.my.id';
     return undefined;
   }),
   ```

### Verification

After the fix, test by:
1. Creating an order and proceeding to payment
2. Complete payment via any method
3. Verify the redirect goes to `https://www.dapoerdjawa.my.id/order-success?order_id=...` instead of `https://example.com/success`

---

## BUG-002: No Audit Log [LOW]

### Problem

There is no activity/audit log feature in the Admin or Owner dashboard. No record of who changed what or when. This makes it difficult to track administrative actions like order status changes, product edits, admin account modifications, promo code updates, etc.

### What Needs to Be Built

#### 1. Database: Create `audit_logs` table in Supabase

Run this SQL migration in Supabase SQL Editor:

```sql
-- Create audit_logs table
CREATE TABLE IF NOT EXISTS audit_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id),
  user_email TEXT NOT NULL,
  user_role TEXT NOT NULL CHECK (user_role IN ('admin', 'owner')),
  action TEXT NOT NULL,
  entity_type TEXT NOT NULL,
  entity_id TEXT,
  details JSONB DEFAULT '{}',
  ip_address TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Index for fast queries by time (dashboard shows recent first)
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at DESC);

-- Index for filtering by user
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);

-- Index for filtering by entity
CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_type, entity_id);

-- Enable RLS
ALTER TABLE audit_logs ENABLE ROW LEVEL SECURITY;

-- Only admin/owner can read audit logs (via service role from backend)
-- No direct client access needed — all access goes through the backend API
CREATE POLICY "Service role full access" ON audit_logs
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- Revoke direct access from anon and authenticated roles
REVOKE ALL ON audit_logs FROM anon, authenticated;

-- Grant access only to service_role (backend uses this)
GRANT ALL ON audit_logs TO service_role;
```

#### 2. Backend: Create Audit Log Module

Create `backend/src/modules/audit/`:

**`audit.module.ts`**
```typescript
import { Module, Global } from '@nestjs/common';
import { AuditService } from './audit.service';
import { AuditController } from './audit.controller';

@Global()
@Module({
  providers: [AuditService],
  controllers: [AuditController],
  exports: [AuditService],
})
export class AuditModule {}
```

**`audit.service.ts`**
```typescript
import { Injectable, Logger } from '@nestjs/common';
import { SupabaseService } from '../auth/supabase.service';

export interface AuditLogEntry {
  user_id: string;
  user_email: string;
  user_role: string;
  action: string;        // e.g. 'update_order_status', 'create_product', 'delete_admin'
  entity_type: string;   // e.g. 'order', 'product', 'admin', 'promo', 'banner'
  entity_id?: string;    // e.g. order UUID, product UUID
  details?: Record<string, unknown>;  // e.g. { from: 'pending', to: 'paid' }
  ip_address?: string;
}

@Injectable()
export class AuditService {
  private readonly logger = new Logger(AuditService.name);

  constructor(private readonly supabaseService: SupabaseService) {}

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
          ip_address: entry.ip_address || null,
        });

      if (error) {
        this.logger.error(`Failed to write audit log: ${error.message}`, { entry });
      }
    } catch (err) {
      // Audit logging must never break the main operation
      this.logger.error('Audit log write failed', err);
    }
  }

  async getLogs(options: {
    page?: number;
    limit?: number;
    entity_type?: string;
    user_id?: string;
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
    if (options.user_id) {
      query = query.eq('user_id', options.user_id);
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
```

**`audit.controller.ts`**
```typescript
import { Controller, Get, Query, UseGuards } from '@nestjs/common';
import { AuditService } from './audit.service';
import { SupabaseAuthGuard } from '../../common/guards/supabase-auth.guard';
import { RolesGuard } from '../../common/guards/roles.guard';
import { Roles } from '../../common/decorators/roles.decorator';

@Controller('audit')
@UseGuards(SupabaseAuthGuard, RolesGuard)
export class AuditController {
  constructor(private readonly auditService: AuditService) {}

  @Get('logs')
  @Roles('owner')
  async getLogs(
    @Query('page') page?: string,
    @Query('limit') limit?: string,
    @Query('entity_type') entityType?: string,
    @Query('user_id') userId?: string,
  ) {
    return this.auditService.getLogs({
      page: page ? parseInt(page, 10) : 1,
      limit: limit ? parseInt(limit, 10) : 50,
      entity_type: entityType,
      user_id: userId,
    });
  }
}
```

#### 3. Backend: Integrate Audit Logging Into Existing Services

Import `AuditModule` in `app.module.ts`.

Then inject `AuditService` into existing modules and add `this.auditService.log(...)` calls at key mutation points. Examples:

**In `admin.service.ts`** (order status changes):
```typescript
// After updating order status:
await this.auditService.log({
  user_id: currentUser.id,
  user_email: currentUser.email,
  user_role: currentUser.role,
  action: 'update_order_status',
  entity_type: 'order',
  entity_id: orderId,
  details: { from: previousStatus, to: newStatus },
});
```

**In `settings.service.ts`** (promo codes, banners, admin management):
```typescript
// After creating/updating/deleting a promo code:
await this.auditService.log({
  user_id: currentUser.id,
  user_email: currentUser.email,
  user_role: currentUser.role,
  action: 'create_promo',    // or 'update_promo', 'delete_promo'
  entity_type: 'promo',
  entity_id: promoId,
  details: { code: promoCode },
});
```

Key actions to audit:
| Action | entity_type | When |
|--------|------------|------|
| `update_order_status` | `order` | Admin changes order status (paid→shipped, etc.) |
| `request_shipment` | `order` | Admin clicks "Atur Pengiriman" |
| `cancel_order` | `order` | Admin cancels an order |
| `create_product` | `product` | Owner adds new product |
| `update_product` | `product` | Owner/Admin edits product |
| `delete_product` | `product` | Owner/Admin deletes product |
| `create_admin` | `admin` | Owner adds admin account |
| `delete_admin` | `admin` | Owner removes admin account |
| `create_promo` | `promo` | Owner creates promo code |
| `update_promo` | `promo` | Owner updates promo code |
| `delete_promo` | `promo` | Owner deletes promo code |
| `update_banner` | `banner` | Owner updates carousel banner |

#### 4. Frontend: Add Audit Log Tab in Owner Dashboard

Add a new tab to the owner dashboard sidebar.

**Update `frontend/app/dashboard/components/Sidebar.tsx`:**

Add to `NAV_ITEMS` array:
```typescript
{ id: 'audit', label: 'Log Aktivitas', roles: ['owner'] },
```

**Update `frontend/types/dashboard.ts`:**

Change `Tab` type:
```typescript
export type Tab = 'overview' | 'products' | 'orders' | 'settings' | 'audit';
```

**Create `frontend/app/dashboard/components/tabs/AuditTab.tsx`:**

Build a table component that:
- Fetches `GET /audit/logs?page=1&limit=50` from the backend API
- Displays columns: Waktu (timestamp), Pengguna (user email), Aksi (action), Entitas (entity_type + entity_id), Detail (JSON details formatted nicely)
- Has pagination (Sebelumnya / Selanjutnya)
- Has a filter dropdown for entity_type (Semua, Pesanan, Produk, Admin, Promo, Banner)
- Uses the same table styling as `OrdersTab.tsx` for consistency
- Timestamps formatted in Indonesian locale: `new Date(log.created_at).toLocaleString('id-ID')`

**Action label mapping for display:**
```typescript
const ACTION_LABELS: Record<string, string> = {
  update_order_status: 'Ubah Status Pesanan',
  request_shipment: 'Atur Pengiriman',
  cancel_order: 'Batalkan Pesanan',
  create_product: 'Tambah Produk',
  update_product: 'Edit Produk',
  delete_product: 'Hapus Produk',
  create_admin: 'Tambah Admin',
  delete_admin: 'Hapus Admin',
  create_promo: 'Tambah Promo',
  update_promo: 'Edit Promo',
  delete_promo: 'Hapus Promo',
  update_banner: 'Edit Banner',
};
```

**Update `frontend/app/dashboard/components/DashboardClient.tsx`:**

Add rendering for the audit tab:
```tsx
{activeTab === 'audit' && role === 'owner' && <AuditTab />}
```

### Verification

After implementing:
1. Log in as Owner
2. Go to Dashboard — you should see a new "Log Aktivitas" tab
3. Perform an action (e.g. change an order status)
4. Go back to Log Aktivitas tab — the action should appear with timestamp, user, and details
5. Test the filter dropdown (e.g. filter by "Pesanan" to see only order-related logs)
6. Test pagination if there are enough entries

---

## Summary

| Bug | Severity | Effort | Files Changed |
|-----|----------|--------|---------------|
| BUG-001 | CRITICAL | Small (~5 lines) | `backend/src/modules/payment/payment.service.ts`, `backend/.env.example`, `backend/.env`, unit test |
| BUG-002 | LOW | Medium (new module + UI) | New SQL migration, new `backend/src/modules/audit/` (3 files), update `app.module.ts`, add audit calls in `admin.service.ts` + `settings.service.ts`, new `AuditTab.tsx`, update `Sidebar.tsx` + `DashboardClient.tsx` + `dashboard.ts` types |

Start with BUG-001 — it's a 5-line fix that directly impacts users right now.
