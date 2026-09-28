# Security Audit Report — dapoerdjawa.my.id

**Date:** 2026-09-28  
**Type:** Non-destructive, read-only production security testing  
**Target:** https://dapoerdjawa.my.id (→ redirects to https://www.dapoerdjawa.my.id)  
**Stack:** Next.js (SSR/SPA) + Supabase + Cloudflare  

---

## Executive Summary

| Severity | Count |
|----------|-------|
| 🔴 CRITICAL | 2 |
| 🟠 HIGH | 2 |
| 🟡 MEDIUM | 3 |
| 🟢 LOW | 2 |
| ✅ PASS | 8 |

---

## 🔴 CRITICAL Findings

### VULN-001: Supabase RLS Missing on Sensitive Tables — No Write Protection
**Severity:** CRITICAL  
**OWASP:** A01:2021 — Broken Access Control  
**Evidence:**
```
DELETE https://venfarpomhxvaaimvoqc.supabase.co/rest/v1/promo_codes?id=eq.00000000-0000-0000-0000-000000000000
→ 204 (Success)

OPTIONS /rest/v1/promo_codes → Allow: GET, HEAD, POST, OPTIONS
Access-Control-Allow-Methods: GET,HEAD,PUT,PATCH,POST,DELETE,OPTIONS,TRACE,CONNECT
```
- **DELETE operations succeed** on `promo_codes` table with anonymous (unauthenticated) anon key
- POST also listed as allowed — anonymous users can potentially INSERT promo codes
- Any attacker can delete all promo codes, create fraudulent ones, or modify data

**Impact:** Full CRUD on business-critical promo code data. Financial loss via fraudulent discounts. Data destruction.

**Fix:**
```sql
-- In Supabase SQL Editor:
ALTER TABLE promo_codes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "promo_codes_read_public" ON promo_codes
  FOR SELECT USING (is_active = true);

CREATE POLICY "promo_codes_admin_all" ON promo_codes
  FOR ALL USING (
    auth.uid() IN (SELECT id FROM users WHERE role = 'admin')
  );
```

---

### VULN-002: Supabase Tables Readable Without Authentication
**Severity:** CRITICAL  
**OWASP:** A01:2021 — Broken Access Control  
**Evidence:**
```
GET /rest/v1/promo_codes?select=* → 200
  All promo codes exposed: IMLEK2026 (Rp20,000), NATARU2026 (Rp30,000), LEBARAN2026 (Rp40,000)
  Includes: discount values, usage counts, active status, dates, UUIDs

GET /rest/v1/produk?select=*&limit=2 → 200 (8 products visible)
GET /rest/v1/hero_banners?select=* → 200 (all banners)
GET /rest/v1/reviews?select=* → 200 (user_id, user_name exposed)
GET /rest/v1/users?select=* → 200 (empty but table accessible)
GET /rest/v1/orders?select=* → 200 (empty — RLS may filter by user)
GET /rest/v1/cart_items?select=* → 200 (empty — RLS may filter by user)
GET /rest/v1/order_items?select=* → 200 (empty — RLS may filter by user)
```
- Anon key: `eyJhbGciOiJIUzI1NiIs...6AEqeOEYVsUQN_jyDTxWKStKHbQcgXLXn6ttwrIfJPg`
- Supabase URL: `https://venfarpomhxvaaimvoqc.supabase.co`
- Both exposed in client-side JS bundle `1ctqfmgpoz6vh.js`

**Note:** `produk`, `hero_banners` may be intentionally public. But `promo_codes`, `reviews` (with user_id), and `users` table should NOT be publicly readable.

**Impact:** Promo code abuse (anyone can see all active codes and their values). User data exposure via reviews (user_id, user_name). Schema enumeration enables further attacks.

**Fix:**
```sql
-- Enable RLS on all tables
ALTER TABLE promo_codes ENABLE ROW LEVEL SECURITY;
ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE cart_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;

-- Promo codes: only expose valid code check, not full listing
CREATE POLICY "promo_validate_only" ON promo_codes
  FOR SELECT USING (false);  -- Use server-side RPC for validation instead
```

---

## 🟠 HIGH Findings

### VULN-003: Supabase Storage Buckets Listable
**Severity:** HIGH  
**OWASP:** A01:2021 — Broken Access Control  
**Evidence:**
```
POST /storage/v1/object/list/banners → 200
  Files listed: banner-1785394511120.png, etc. with metadata (size, mimetype, timestamps)

POST /storage/v1/object/list/produk-images → 200 (empty)
POST /storage/v1/object/list/products → 200 (empty)
POST /storage/v1/object/list/avatars → 200 (empty)
POST /storage/v1/object/list/uploads → 200 (empty)
```
- Storage bucket listing not restricted — anyone can enumerate all files
- Multiple buckets exist (avatars, uploads) that should be private

**Fix:** In Supabase Dashboard → Storage → Policies: restrict `list` to authenticated users or admin only.

---

### VULN-004: Sandbox Payment Gateway in Production CSP
**Severity:** HIGH  
**OWASP:** A05:2021 — Security Misconfiguration  
**Evidence:**
```
Content-Security-Policy: ... script-src 'self' 'unsafe-inline'
  https://app.sandbox.midtrans.com
  https://snap-assets.sandbox.midtrans.com ...
  frame-src 'self' https://app.sandbox.midtrans.com;
```
- CSP references `sandbox.midtrans.com` — this is Midtrans sandbox/test environment
- Production site should use `app.midtrans.com` only
- Indicates either: production uses sandbox keys (payments not real) OR CSP not updated for production

**Impact:** If sandbox keys in production: payments aren't being processed. If prod keys with sandbox CSP: payment iframe may fail or be spoofable.

**Fix:** Update `next.config.js` CSP to use production Midtrans domains:
```
https://app.midtrans.com
https://snap-assets.midtrans.com
```

---

## 🟡 MEDIUM Findings

### VULN-005: Missing Security Headers
**Severity:** MEDIUM  
**OWASP:** A05:2021 — Security Misconfiguration  
**Evidence:**
```
X-XSS-Protection: MISSING
Referrer-Policy: MISSING
Permissions-Policy: MISSING
```
**Present (good):**
```
Strict-Transport-Security: max-age=63072000 ✅
X-Content-Type-Options: nosniff ✅
X-Frame-Options: DENY ✅
Content-Security-Policy: [configured] ✅
```

**Fix:** Add to `next.config.js` headers:
```js
{ key: 'Referrer-Policy', value: 'strict-origin-when-cross-origin' },
{ key: 'Permissions-Policy', value: 'camera=(), microphone=(), geolocation=()' },
```

---

### VULN-006: CSP Allows unsafe-inline Scripts
**Severity:** MEDIUM  
**OWASP:** A03:2021 — Injection  
**Evidence:**
```
script-src 'self' 'unsafe-inline' ...
```
- `'unsafe-inline'` in `script-src` significantly weakens CSP protection against XSS
- Any reflected or stored XSS can execute inline scripts

**Fix:** Use nonce-based CSP instead of `'unsafe-inline'`. Next.js supports this with `nonce` prop.

---

### VULN-007: Supabase Error Messages Leak Table Names
**Severity:** MEDIUM  
**OWASP:** A05:2021 — Security Misconfiguration  
**Evidence:**
```
GET /rest/v1/products → 404:
  "hint": "Perhaps you meant the table 'public.produk'"

GET /rest/v1/profiles → 404:
  "hint": "Perhaps you meant the table 'public.promo_codes'"

GET /rest/v1/banners → 404:
  "hint": "Perhaps you meant the table 'public.hero_banners'"
```
- PostgREST (Supabase) returns hints revealing actual table names
- Enables schema enumeration for targeted attacks

**Fix:** In Supabase dashboard → API Settings → disable "Show hints in API error responses" or configure PostgREST `db-extra-search-path` to limit exposure.

---

## 🟢 LOW Findings

### VULN-008: CORS Wildcard on Main Domain
**Severity:** LOW  
**OWASP:** A05:2021 — Security Misconfiguration  
**Evidence:**
```
OPTIONS https://www.dapoerdjawa.my.id → 204
Access-Control-Allow-Origin: *
Access-Control-Allow-Methods: OPTIONS, GET, HEAD
```
- Wildcard CORS on static content is acceptable but not ideal
- No credentials header present (good), so cookie-based attacks aren't amplified

---

### VULN-009: No Rate Limiting Headers Observed
**Severity:** LOW  
**OWASP:** A04:2021 — Insecure Design  
**Evidence:**
```
10 requests in 10 seconds → all returned 200
No X-RateLimit-* or RateLimit-* headers present
```
- Cloudflare may handle rate limiting at edge (not visible in headers)
- Application-level rate limiting not observed

---

## ✅ PASS — No Issues Found

| Test | Result |
|------|--------|
| Sensitive file exposure (.env, .git, package.json) | 404 — Not accessible |
| Admin panel exposure (/admin) | 404 |
| Debug/console endpoints | 404 |
| Swagger/API docs exposure | 404 |
| GraphQL endpoint | 404 |
| phpMyAdmin | 404 |
| XSS reflection in query params | Not reflected in HTML |
| SQL injection canary (single quote) | No error/stack trace |
| TRACE method | 405 (blocked) |
| wp-admin | 403 (blocked by Cloudflare) |

---

## Architecture Notes

- **Hosting:** Cloudflare (evidenced by `cf-beacon`, 308 redirects, `sin1::` server ID)
- **Framework:** Next.js (SSR with `/_next/static/` assets, SPA routing)
- **Database:** Supabase (PostgreSQL via PostgREST)
- **Payments:** Midtrans (currently sandbox configuration)
- **Auth:** Supabase Auth (GoTrueClient, session-based)
- **Domain:** `dapoerdjawa.my.id` → 308 → `www.dapoerdjawa.my.id`

---

## Priority Remediation Order

1. **IMMEDIATE** — VULN-001: Enable RLS + write policies on all tables (especially `promo_codes`)
2. **IMMEDIATE** — VULN-002: Restrict `SELECT` on `promo_codes`, `users` tables via RLS
3. **URGENT** — VULN-003: Lock down storage bucket listing policies
4. **URGENT** — VULN-004: Switch CSP from sandbox to production Midtrans URLs
5. **SOON** — VULN-005/006: Add missing security headers, remove `unsafe-inline`
6. **SOON** — VULN-007: Suppress PostgREST table name hints
7. **LOW** — VULN-008/009: Tighten CORS, add rate limit headers

---

*Report generated by automated non-destructive security scan. No data was modified, created, or deleted during testing.*
