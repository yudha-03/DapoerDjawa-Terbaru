# DapoerDjawa — Security Audit Report

## Overview

| Item | Detail |
|------|--------|
| **Script** | `backend/scripts/security-audit.ts` |
| **Target** | `https://dapoerdjawa.onrender.com` (override via `API_URL`) |
| **Framework** | NestJS with Helmet, CORS whitelist, ValidationPipe |

## How to run

```bash
cd backend
npx ts-node --skip-project scripts/security-audit.ts

# Against local dev
API_URL=http://localhost:3001 npx ts-node --skip-project scripts/security-audit.ts
```

Exit code 1 if any test fails, 0 if all pass.

## Tests (21 checks across 8 categories)

### Headers (5 checks)
| Test | What it verifies |
|------|-----------------|
| Strict-Transport-Security | HSTS present (Helmet configured: 2yr, includeSubDomains, preload) |
| X-Content-Type-Options | `nosniff` set |
| X-Frame-Options | Clickjacking protection |
| Content-Security-Policy | CSP header present |
| X-Powered-By hidden | Helmet removes this by default |

### Injection (3 checks)
| Test | What it verifies |
|------|-----------------|
| SQL Injection — query param | `1' OR '1'='1` in search doesn't leak SQL errors |
| SQL Injection — path param | `; DROP TABLE` in URL path returns 4xx not 500 |
| NoSQL Injection — JSON operator | `{$gt:""}` in login body rejected by ValidationPipe |

### XSS (2 checks)
| Test | What it verifies |
|------|-----------------|
| Reflected XSS in query | `<script>alert(1)</script>` not echoed back |
| XSS in POST body | `<img onerror=...>` not reflected in error response |

### Auth (4 checks)
| Test | What it verifies |
|------|-----------------|
| Protected route unauthenticated | `/orders` returns 401/403 without token |
| Admin route unauthenticated | `/admin/orders` returns 401/403 |
| Admin route forged JWT | Random JWT with `role:admin` rejected |
| JWT none-algorithm attack | `alg:none` token rejected |

### CORS (2 checks)
| Test | What it verifies |
|------|-----------------|
| Unauthorized origin | `evil-site.com` doesn't get `Access-Control-Allow-Origin` |
| Preflight unauthorized | OPTIONS with bad origin blocked |

### InfoLeak (3 checks)
| Test | What it verifies |
|------|-----------------|
| 404 hides stack trace | No `.ts:` or `at ` in response body |
| 500 hides internals | Malformed JSON returns sanitized error |
| Swagger docs exposure | `/api/docs` returns 404 in prod (or flagged as warning) |

### DoS (1 check)
| Test | What it verifies |
|------|-----------------|
| Rate-limit headers | `x-ratelimit-*` or `ratelimit-*` headers present |

### Payment (1 check)
| Test | What it verifies |
|------|-----------------|
| Webhook unsigned payload | Unsigned Midtrans webhook doesn't process fake order |

## Existing security posture (from code review)

**✅ Strong**
- Helmet v8.3 with HSTS (2yr, preload)
- CORS: origin whitelist from `FRONTEND_URL` env, not `*`
- `ValidationPipe({ whitelist: true, forbidNonWhitelisted: true })` strips unknown fields
- `HttpExceptionFilter`: catches all exceptions, hides stack traces on 500, returns generic Indonesian error message
- TypeORM parameterized queries prevent SQL injection

**⚠️ Notes**
- Swagger (`/api/docs`) is mounted unconditionally — consider disabling in production
- No explicit CSP configured in Helmet (uses default)
- Rate limiting should be verified with `@nestjs/throttler` or similar

## CI Integration

Add to `package.json`:
```json
"scripts": {
  "security:audit": "ts-node --skip-project scripts/security-audit.ts"
}
```

Or in GitHub Actions:
```yaml
- name: Security audit
  run: npx ts-node --skip-project scripts/security-audit.ts
  env:
    API_URL: ${{ secrets.STAGING_URL }}
  working-directory: backend
```
