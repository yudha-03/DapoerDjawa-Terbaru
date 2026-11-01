/**
 * DapoerDjawa Security Audit Script
 * Tests OWASP Top 10 vulnerabilities against the backend API.
 *
 * Run:
 *   npx ts-node --skip-project scripts/security-audit.ts
 *
 * Override target:
 *   API_URL=http://localhost:3001 npx ts-node --skip-project scripts/security-audit.ts
 */

const BASE = (process.env.API_URL || 'https://dapoerdjawa.onrender.com').replace(
  /\/$/,
  '',
);

interface TestResult {
  name: string;
  category: string;
  passed: boolean;
  detail: string;
}

const results: TestResult[] = [];

async function check(
  name: string,
  category: string,
  fn: () => Promise<{ passed: boolean; detail: string }>,
) {
  try {
    const { passed, detail } = await fn();
    results.push({ name, category, passed, detail });
  } catch (e: any) {
    results.push({ name, category, passed: false, detail: `Error: ${e.message}` });
  }
}

// ─── helpers ────────────────────────────────────────────────────────────────
function hdr(res: Response, name: string): string | null {
  return res.headers.get(name);
}

async function bodyText(res: Response): Promise<string> {
  return res.text();
}

// ─── test suites ────────────────────────────────────────────────────────────
async function securityHeaders() {
  await check('Strict-Transport-Security', 'Headers', async () => {
    const res = await fetch(BASE);
    const hsts = hdr(res, 'strict-transport-security');
    return { passed: !!hsts, detail: hsts || 'Missing HSTS header' };
  });

  await check('X-Content-Type-Options', 'Headers', async () => {
    const res = await fetch(BASE);
    const val = hdr(res, 'x-content-type-options');
    return { passed: val === 'nosniff', detail: val || 'Missing' };
  });

  await check('X-Frame-Options', 'Headers', async () => {
    const res = await fetch(BASE);
    const val = hdr(res, 'x-frame-options');
    return { passed: !!val, detail: val || 'Missing' };
  });

  await check('Content-Security-Policy', 'Headers', async () => {
    const res = await fetch(BASE);
    const csp = hdr(res, 'content-security-policy');
    return { passed: !!csp, detail: csp ? 'Present' : 'Missing CSP header' };
  });

  await check('X-Powered-By hidden', 'Headers', async () => {
    const res = await fetch(BASE);
    const xpb = hdr(res, 'x-powered-by');
    return { passed: !xpb, detail: xpb ? `Exposed: ${xpb}` : 'Hidden (good)' };
  });
}

async function injectionTests() {
  await check('SQL Injection - query param', 'Injection', async () => {
    const res = await fetch(`${BASE}/products?search=1' OR '1'='1`);
    const body = await bodyText(res);
    const lower = body.toLowerCase();
    return {
      passed: !lower.includes('syntax') && !lower.includes('pg_') && res.status !== 500,
      detail: `Status ${res.status} - ${body.length > 100 ? 'Response OK (no SQL leak)' : body}`,
    };
  });

  await check('SQL Injection - path param', 'Injection', async () => {
    const res = await fetch(`${BASE}/orders/1;DROP TABLE orders;--`);
    return { passed: res.status !== 500, detail: `Status ${res.status}` };
  });

  await check('NoSQL Injection - JSON operator', 'Injection', async () => {
    const res = await fetch(`${BASE}/auth/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email: { $gt: '' }, password: { $gt: '' } }),
    });
    return {
      passed: res.status === 400 || res.status === 401 || res.status === 422,
      detail: `Status ${res.status}`,
    };
  });
}

async function xssTests() {
  await check('XSS - reflected in query', 'XSS', async () => {
    const payload = '<script>alert(1)</script>';
    const res = await fetch(`${BASE}/products?search=${encodeURIComponent(payload)}`);
    const body = await bodyText(res);
    return {
      passed: !body.includes(payload),
      detail: body.includes('<script>') ? 'VULNERABLE - script reflected' : 'Safe',
    };
  });

  await check('XSS - in POST body', 'XSS', async () => {
    const res = await fetch(`${BASE}/auth/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        email: '<img src=x onerror=alert(1)>',
        password: 'test',
      }),
    });
    const body = await bodyText(res);
    return {
      passed: !body.includes('onerror='),
      detail: body.includes('onerror') ? 'VULNERABLE - XSS reflected' : 'Safe',
    };
  });
}

async function authTests() {
  await check('Protected route rejects unauthenticated', 'Auth', async () => {
    const res = await fetch(`${BASE}/orders`, {
      headers: { 'Content-Type': 'application/json' },
    });
    return {
      passed: res.status === 401 || res.status === 403,
      detail: `Status ${res.status}`,
    };
  });

  await check('Admin route rejects unauthenticated', 'Auth', async () => {
    const res = await fetch(`${BASE}/admin/orders`);
    return {
      passed: res.status === 401 || res.status === 403,
      detail: `Status ${res.status}`,
    };
  });

  await check('Admin route rejects forged JWT', 'Auth', async () => {
    const res = await fetch(`${BASE}/admin/orders`, {
      headers: { Authorization: 'Bearer eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxIiwicm9sZSI6ImFkbWluIn0.fake' },
    });
    return {
      passed: res.status === 401 || res.status === 403,
      detail: `Status ${res.status}`,
    };
  });

  await check('JWT none-algorithm attack', 'Auth', async () => {
    // header: {"alg":"none","typ":"JWT"}, payload: {"sub":"1","role":"admin"}
    const header = Buffer.from('{"alg":"none","typ":"JWT"}').toString('base64url');
    const payload = Buffer.from('{"sub":"1","role":"admin"}').toString('base64url');
    const token = `${header}.${payload}.`;
    const res = await fetch(`${BASE}/admin/orders`, {
      headers: { Authorization: `Bearer ${token}` },
    });
    return {
      passed: res.status === 401 || res.status === 403,
      detail: `Status ${res.status}`,
    };
  });
}

async function corsTests() {
  await check('CORS rejects unauthorized origin', 'CORS', async () => {
    const res = await fetch(`${BASE}/products`, {
      headers: { Origin: 'https://evil-site.com' },
    });
    const acao = hdr(res, 'access-control-allow-origin');
    return {
      passed: acao !== '*' && acao !== 'https://evil-site.com',
      detail: `Access-Control-Allow-Origin: ${acao || 'not set'}`,
    };
  });

  await check('CORS preflight rejects unauthorized origin', 'CORS', async () => {
    const res = await fetch(`${BASE}/products`, {
      method: 'OPTIONS',
      headers: {
        Origin: 'https://evil-site.com',
        'Access-Control-Request-Method': 'POST',
      },
    });
    const acao = hdr(res, 'access-control-allow-origin');
    return {
      passed: acao !== '*' && acao !== 'https://evil-site.com',
      detail: `Preflight ACAO: ${acao || 'not set'}`,
    };
  });
}

async function infoLeakTests() {
  await check('404 hides stack trace', 'InfoLeak', async () => {
    const res = await fetch(`${BASE}/nonexistent-endpoint-xyz`);
    const body = await bodyText(res);
    return {
      passed: !body.includes('at ') && !body.includes('.ts:') && !body.includes('.js:'),
      detail: body.length > 200 ? 'Response sanitized' : body,
    };
  });

  await check('500 hides internals (malformed body)', 'InfoLeak', async () => {
    const res = await fetch(`${BASE}/auth/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: '{bad json',
    });
    const body = await bodyText(res);
    return {
      passed: !body.includes('SyntaxError') && !body.includes('node_modules'),
      detail: body.length > 200 ? 'Error sanitized' : body,
    };
  });

  await check('Swagger docs not exposed in production', 'InfoLeak', async () => {
    const res = await fetch(`${BASE}/api/docs`);
    // In prod this might be intentional, flag as info
    return {
      passed: res.status === 404,
      detail: res.status === 200 ? 'WARNING - Swagger exposed (may be intentional)' : `Status ${res.status}`,
    };
  });
}

async function rateLimitTests() {
  await check('Rate limiting headers present', 'DoS', async () => {
    const res = await fetch(`${BASE}/products`);
    const remaining = hdr(res, 'x-ratelimit-remaining') || hdr(res, 'ratelimit-remaining');
    const limit = hdr(res, 'x-ratelimit-limit') || hdr(res, 'ratelimit-limit');
    return {
      passed: !!(remaining || limit),
      detail: limit ? `Limit: ${limit}, Remaining: ${remaining}` : 'No rate-limit headers found',
    };
  });
}

async function paymentTests() {
  await check('Webhook rejects unsigned payload', 'Payment', async () => {
    const res = await fetch(`${BASE}/payment/webhook`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        order_id: 'FAKE-999',
        transaction_status: 'capture',
        fraud_status: 'accept',
      }),
    });
    return {
      passed: res.status === 200 || res.status === 403,
      detail: `Status ${res.status}`,
    };
  });
}

// ─── runner ─────────────────────────────────────────────────────────────────
async function run() {
  console.log(`\n🔒 DapoerDjawa Security Audit`);
  console.log(`Target: ${BASE}`);
  console.log(`Time:   ${new Date().toISOString()}\n`);

  await securityHeaders();
  await injectionTests();
  await xssTests();
  await authTests();
  await corsTests();
  await infoLeakTests();
  await rateLimitTests();
  await paymentTests();

  // ── report ──
  console.log('\n' + '='.repeat(70));
  console.log('SECURITY AUDIT RESULTS');
  console.log('='.repeat(70));

  const categories = [...new Set(results.map((r) => r.category))];
  let passCount = 0;
  let failCount = 0;

  for (const cat of categories) {
    console.log(`\n📋 ${cat}:`);
    for (const r of results.filter((r) => r.category === cat)) {
      const icon = r.passed ? '✅' : '❌';
      console.log(`  ${icon} ${r.name}: ${r.detail}`);
      if (r.passed) passCount++;
      else failCount++;
    }
  }

  console.log('\n' + '='.repeat(70));
  console.log(
    `TOTAL: ${passCount} passed, ${failCount} failed out of ${results.length} tests`,
  );
  console.log('='.repeat(70) + '\n');

  // Exit with non-zero if any failures
  if (failCount > 0) process.exit(1);
}

run().catch(console.error);
