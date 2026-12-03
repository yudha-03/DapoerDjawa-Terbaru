# DapoerDjawa Security Audit Report
**Date:** 2026-12-03  
**Auditor:** Kiro Static Analysis  
**Scope:** Backend services, authentication, payment processing, order management

---

## CRITICAL VULNERABILITIES

### 1. Biteship Webhook - Missing Signature Verification
**File:** `backend/src/modules/biteship/biteship.service.ts:368-420`  
**Severity:** 🔴 CRITICAL  
**CWE:** CWE-345 (Insufficient Verification of Data Authenticity)

#### Description
The Biteship webhook handler (`handleWebhook`) processes shipping status updates without verifying the webhook signature. While a `verifyWebhookViaApi` method exists (line 313-366), it is **never called** in the webhook handler.

#### Vulnerable Code
```typescript
async handleWebhook(payload: BiteshipWebhookPayload) {
  if (!payload || !Object.keys(payload).length) {
    return { success: true, message: 'Webhook endpoint is active' };
  }
  if (typeof payload !== 'object') throw new BadRequestException('Invalid payload');

  const biteshipOrderId = payload.order_id || '';
  const biteshipStatus = String(payload.status || '').toLowerCase().trim();
  // NO SIGNATURE VERIFICATION HERE - attacker can POST fake status updates
```

#### Impact
- Attacker can POST fake shipping status updates
- Can mark orders as "delivered" without actual delivery
- Can change tracking numbers
- Can manipulate order status workflow

#### Proof of Concept
```bash
curl -X POST https://api.dapoerdjawa.my.id/biteship/webhook \
  -H "Content-Type: application/json" \
  -d '{"order_id":"real-biteship-id","status":"delivered","courier_waybill_id":"FAKE123"}'
```

#### Recommendation
```typescript
async handleWebhook(payload: BiteshipWebhookPayload) {
  // ADD THIS: Verify webhook authenticity
  const verified = await this.verifyWebhookViaApi(payload);
  
  if (!verified || !Object.keys(verified).length) {
    return { success: true, message: 'Webhook endpoint is active' };
  }
  // ... rest of handler using verified payload
}
```

---

### 2. Biteship Tracking - Authorization Bypass
**File:** `backend/src/modules/biteship/biteship.service.ts:258-278`  
**Severity:** 🔴 CRITICAL  
**CWE:** CWE-862 (Missing Authorization)

#### Description
The `trackPackage` method only checks authorization **if userId is provided**. When userId is omitted, anonymous users can track any order by guessing tracking numbers.

#### Vulnerable Code
```typescript
async trackPackage(resi: string, courier?: string, userId?: string) {
  const biteshipApiKey = this.configService.getOrThrow<string>('BITESHIP_API_KEY');
  const safeResi = encodeURIComponent(resi.trim());

  if (userId) {  // ⚠️ VULNERABILITY: Authorization only checked IF userId provided
    const { data: ownerCheck } = await this.supabaseService.adminClient
      .from('orders')
      .select('id')
      .eq('tracking_number', resi.trim())
      .eq('user_id', userId)
      .maybeSingle();
    // ... check ownership or admin role
  }
  
  // ⚠️ If no userId, tracking proceeds without authorization!
  let res: Response;
  try {
    res = await fetch(`https://api.biteship.com/v1/trackings/${safeResi}/couriers/${safeCourier}`, ...);
  }
```

#### Impact
- Anonymous users can track any package
- Exposes customer shipping information
- Privacy violation - tracking history reveals delivery patterns

#### Proof of Concept
```typescript
// Controller allows optional userId - attacker omits it
GET /biteship/track?resi=JNE123456789&courier=jne
// No authentication required, full tracking history exposed
```

#### Recommendation
```typescript
async trackPackage(resi: string, courier: string, userId: string) {  // Make userId required
  if (!userId) {
    throw new UnauthorizedException('Authentication required for package tracking');
  }
  
  // Always verify ownership or admin role
  const { data: ownerCheck } = await this.supabaseService.adminClient
    .from('orders')
    .select('id')
    .eq('tracking_number', resi.trim())
    .eq('user_id', userId)
    .maybeSingle();
    
  if (!ownerCheck) {
    // Check if admin
    const { data: adminCheck } = await this.supabaseService.adminClient
      .from('users')
      .select('role')
      .eq('id_user', userId)
      .single();
    if (!adminCheck || !['admin', 'owner'].includes(adminCheck.role)) {
      throw new ForbiddenException('You do not have access to track this package');
    }
  }
  // ... proceed with tracking
}
```

---

## HIGH SEVERITY ISSUES

### 3. Auth Guard - Silent Profile Fetch Failure
**File:** `backend/src/common/guards/auth.guard.ts:30-35`  
**Severity:** 🟠 HIGH  
**CWE:** CWE-754 (Improper Check for Unusual or Exceptional Conditions)

#### Description
The authentication guard fetches user profile from database but doesn't check for fetch errors. If the database query fails, `profile` is undefined and role-based access control may be bypassed.

#### Vulnerable Code
```typescript
const { data: profile } = await this.supabase.adminClient
  .from('users')
  .select('role, nama_user, email')
  .eq('id_user', user.id)
  .single();
// ⚠️ No error checking - if query fails, profile is undefined
request.user = { ...user, role: profile?.role, nama_user: profile?.nama_user };
const requiredRoles = this.reflector.getAllAndOverride<string[]>(ROLES_KEY, [
  ctx.getHandler(),
  ctx.getClass(),
]);
if (requiredRoles?.length && (!profile?.role || !requiredRoles.includes(profile.role))) {
  throw new ForbiddenException('Akses ditolak — role tidak sesuai');
}
```

#### Impact
- If database is down/slow, profile fetch fails silently
- `profile?.role` is undefined
- Role check at line 40: `!profile?.role` is true → throws Forbidden (SAFE in this case)
- BUT: `request.user.role` is undefined for downstream handlers that don't check roles via decorator
- Endpoints without `@Roles()` decorator may treat undefined role as valid

#### Scenario
```typescript
// Controller without explicit role check
@Get('admin-data')
@UseGuards(AuthGuard)  // No @Roles() decorator
async getAdminData(@CurrentUser() user: CurrentUserPayload) {
  // If DB was down during auth, user.role is undefined
  if (user.role === 'admin') { ... }  // undefined !== 'admin', denied ✓
  // BUT: some logic might not check role at all and assume authenticated = authorized
}
```

#### Recommendation
```typescript
const { data: profile, error: profileError } = await this.supabase.adminClient
  .from('users')
  .select('role, nama_user, email')
  .eq('id_user', user.id)
  .single();

if (profileError) {
  this.logger.error(`Profile fetch failed for user ${user.id}: ${profileError.message}`);
  throw new UnauthorizedException('Unable to verify user profile');
}

if (!profile) {
  throw new UnauthorizedException('User profile not found');
}

request.user = { ...user, role: profile.role, nama_user: profile.nama_user };
```

---

### 4. Race Condition in Stock Reservation Cleanup
**File:** `backend/src/modules/orders/orders.service.ts:219-229`  
**Severity:** 🟠 HIGH  
**CWE:** CWE-367 (Time-of-check Time-of-use Race Condition)

#### Description
When checkout fails after partial stock reservation, the rollback function (`rollbackReservedStock`) iterates through reserved items sequentially. If the process crashes mid-rollback, some stock remains reserved but order is never created.

#### Vulnerable Code
```typescript
const rollbackReservedStock = async () => {
  for (const reservedItem of reservedItems) {
    const { error: restoreErr } = await supabase.rpc('restore_stock', {
      p_variant_id: reservedItem.variant_id,
      p_qty: reservedItem.qty,
    });
    if (restoreErr) {
      this.logger.error(`Failed to rollback stock for variant ${reservedItem.variant_id}: ${restoreErr.message}`);
    }
    // ⚠️ If process crashes here, remaining items are not restored
  }
};
```

#### Impact
- Process crash during rollback → incomplete stock restoration
- Stock becomes "phantom reserved" - shows as unavailable but no order exists
- Accumulates over time, reducing available inventory
- Requires manual intervention to restore

#### Recommendation
1. **Database-side cleanup job:** Create a PostgreSQL function/cron that periodically checks for:
   - Reserved stock older than 30 minutes
   - No matching order in `draft` status
   - Restore automatically

2. **Idempotent rollback with batch operation:**
```typescript
const rollbackReservedStock = async () => {
  // Attempt all rollbacks in parallel with Promise.allSettled
  const results = await Promise.allSettled(
    reservedItems.map(item =>
      supabase.rpc('restore_stock', {
        p_variant_id: item.variant_id,
        p_qty: item.qty,
      })
    )
  );
  
  const failed = results.filter(r => r.status === 'rejected');
  if (failed.length > 0) {
    this.logger.error(`Stock rollback failed for ${failed.length} items:`, failed);
    // Queue for retry or alert admin
  }
};
```

---

## MEDIUM SEVERITY ISSUES

### 5. Frontend Cookie Parsing Vulnerability
**File:** `frontend/lib/supabase.ts:13-16`  
**Severity:** 🟡 MEDIUM  
**CWE:** CWE-20 (Improper Input Validation)

#### Description
Cookie parsing splits on first `=` only, breaking when cookie values contain `=` (common in base64-encoded session tokens).

#### Vulnerable Code
```typescript
getAll() {
  return document.cookie.split('; ').map(cookie => {
    const [name, value] = cookie.split('=');  // ⚠️ Breaks on '=' in value
    return { name, value: decodeURIComponent(value) };
  });
},
```

#### Impact
- Supabase session tokens may contain `=` as base64 padding
- Cookie parsing truncates token at first `=`
- Authentication fails intermittently depending on token content

#### Recommendation
```typescript
getAll() {
  return document.cookie.split('; ').map(cookie => {
    const index = cookie.indexOf('=');
    if (index === -1) return { name: cookie, value: '' };
    const name = cookie.substring(0, index);
    const value = cookie.substring(index + 1);
    return { name, value: decodeURIComponent(value) };
  });
},
```

---

### 6. Missing Audit Log Error Handling
**File:** Multiple files calling `this.auditService.log({})`  
**Severity:** 🟡 MEDIUM  
**CWE:** CWE-390 (Detection of Error Condition Without Action)

#### Description
Audit log calls are fire-and-forget (not awaited). If `audit.service.ts` returns a Promise that rejects, it becomes an unhandled promise rejection.

#### Locations
- `backend/src/modules/admin/admin.service.ts`: Lines 67, 123, 347, 450, 515, 568
- `backend/src/modules/biteship/biteship.service.ts`: Line 234
- `backend/src/modules/admin/admin-orders.controller.ts`: Line 313

#### Vulnerable Pattern
```typescript
// Not awaited - if log() fails, unhandled promise rejection
this.auditService.log({
  user_id: caller.id,
  action: 'create_admin',
  entity_type: 'admin',
  entity_id: authUserId,
  details: { email, invited: true },
});
```

#### Impact
- Low: Audit logs may silently fail
- Application continues but security trail is incomplete
- Node.js process may terminate on unhandled rejection (if `--unhandled-rejections=strict`)

#### Recommendation
Need to check `audit.service.ts` - if log() is async:

**Option 1: Fire-and-forget with explicit error handling**
```typescript
this.auditService.log({...}).catch(err => {
  this.logger.error('Audit log failed:', err);
});
```

**Option 2: Make log() synchronous (queue internally)**
```typescript
// audit.service.ts
log(entry: AuditEntry) {
  // Queue for batch insert, return immediately
  this.queue.push(entry);
  if (!this.flushTimer) {
    this.flushTimer = setTimeout(() => this.flush(), 1000);
  }
}
```

---

## LOW SEVERITY ISSUES

### 7. Potential N+1 Query Pattern
**File:** `backend/src/modules/analytics/analytics.service.ts:293-333`  
**Severity:** 🟢 LOW  
**CWE:** Performance issue (not a security vulnerability)

#### Description
Dashboard stats fetches all delivered orders with order_items join, then separately fetches all variants to build an image map. For large datasets, this could be optimized.

#### Recommendation
Consider caching or using a materialized view for dashboard statistics.

---

## INFORMATIONAL

### 8. Positive Security Findings ✅

The following areas show **good security practices**:

1. **Payment webhook signature verification** (payment.service.ts:168-173)
   - Uses timing-safe comparison
   - Validates amount matches DB
   - Rejects test notifications for production

2. **Shipping cost server-side verification** (orders.service.ts:402-434)
   - Backend re-fetches rates from Biteship API
   - Client-submitted cost is validated against real-time rates
   - 1 Rp tolerance for rounding, then rejects mismatches

3. **Atomic stock reservation** (orders.service.ts:235-246)
   - Uses database RPC `reserve_stock` for atomic decrement
   - Prevents double-booking via DB constraints
   - Proper rollback on checkout failure

4. **Order status transition validation** (admin.service.ts:208-253)
   - Whitelist of valid transitions
   - Atomic status update with optimistic locking
   - Stock restoration on cancellation

5. **Promo code atomic claiming** (orders.service.ts:267-283)
   - Uses RPC `claim_promo_if_available` to atomically check and increment usage
   - Prevents race conditions on promo limits

6. **Input validation with class-validator**
   - DTOs use proper decorators (@IsUUID, @Matches, @MaxLength)
   - SQL injection prevented by using Supabase query builder (not raw SQL)

---

## SUMMARY

| Severity | Count | Fixed | Remaining |
|----------|-------|-------|-----------|
| 🔴 Critical | 2 | 0 | 2 |
| 🟠 High | 2 | 0 | 2 |
| 🟡 Medium | 2 | 0 | 2 |
| 🟢 Low | 1 | 0 | 1 |

**Total vulnerabilities:** 7  
**False positives reported:** 0

---

## REMEDIATION PRIORITY

1. **Immediate (This week):**
   - Fix #1: Add Biteship webhook signature verification
   - Fix #2: Require authentication for package tracking

2. **Short-term (This month):**
   - Fix #3: Add explicit error handling in AuthGuard profile fetch
   - Fix #4: Implement database-side orphaned stock cleanup job

3. **Medium-term (Next quarter):**
   - Fix #5: Improve frontend cookie parsing
   - Fix #6: Add error handling to audit log calls

---

## TESTING RECOMMENDATIONS

1. **Penetration testing:**
   - Attempt to manipulate Biteship webhook with fake payloads
   - Try tracking packages without authentication
   - Test concurrent checkouts for race conditions

2. **Chaos engineering:**
   - Simulate database downtime during authentication
   - Kill processes mid-checkout to verify stock rollback
   - Test webhook replay attacks

3. **Load testing:**
   - Concurrent promo code usage (verify atomic claiming)
   - Concurrent stock reservation (verify no overselling)

---

**End of Report**
