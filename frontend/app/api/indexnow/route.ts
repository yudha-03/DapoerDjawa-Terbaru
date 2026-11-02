import { NextRequest, NextResponse } from 'next/server';
import { STORE_DOMAIN } from '@/lib/store-defaults';

export const runtime = 'nodejs';

export async function POST(req: NextRequest) {
  const secret = process.env.INDEXNOW_SECRET;
  const provided = req.headers.get('x-indexnow-secret');
  if (!secret || provided !== secret) {
    return NextResponse.json({ ok: false, hasSecret: !!secret, hasProvided: !!provided }, { status: 401 });
  }

  const body = await req.json().catch(() => null);
  const urls: string[] = Array.isArray(body?.urls) ? body.urls : [];
  if (!urls.length) return NextResponse.json({ ok: false, reason: 'no urls' }, { status: 400 });

  const host = new URL(STORE_DOMAIN).host;
  const key = process.env.INDEXNOW_KEY;
  if (!key) return NextResponse.json({ ok: false, reason: 'no key' }, { status: 500 });

  const res = await fetch('https://api.indexnow.org/indexnow', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json; charset=utf-8' },
    body: JSON.stringify({
      host,
      key,
      keyLocation: `${STORE_DOMAIN}/${key}.txt`,
      urlList: urls.slice(0, 10000),
    }),
  });

  return NextResponse.json({ ok: res.ok, status: res.status });
}
