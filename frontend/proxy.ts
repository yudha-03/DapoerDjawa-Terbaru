import { createServerClient } from '@supabase/ssr';
import { NextResponse, type NextRequest } from 'next/server';

export async function proxy(request: NextRequest) {
  let response = NextResponse.next({ request: { headers: request.headers } });

  const supabase = createServerClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
    {
      cookies: {
        getAll() {
          return request.cookies.getAll();
        },
        setAll(cookiesToSet) {
          cookiesToSet.forEach(({ name, value }) => request.cookies.set(name, value));
          response = NextResponse.next({ request });
          cookiesToSet.forEach(({ name, value, options }) =>
            response.cookies.set(name, value, options)
          );
        },
      },
    }
  );

  const { data: { user } } = await supabase.auth.getUser();
  const path = request.nextUrl.pathname;

  // Query users table once for both OAuth-verify gate and dashboard role check
  let profile: { id_user: string; role?: string } | null = null;
  if (user) {
    const { data } = await supabase
      .from('users')
      .select('id_user, role')
      .eq('id_user', user.id)
      .maybeSingle();
    profile = data;
  }

  // Force unverified OAuth users to /auth/verify
  // User has Supabase session but no row in public.users = not OTP-verified
  if (user && !profile && !path.startsWith('/auth/')) {
    return NextResponse.redirect(new URL('/auth/verify', request.url));
  }

  if (path.startsWith('/dashboard')) {
    if (!user) return NextResponse.redirect(new URL('/login', request.url));

    const role = profile?.role?.toLowerCase();
    if (role !== 'admin' && role !== 'owner') {
      return NextResponse.redirect(new URL('/', request.url));
    }
  }

  return response;
}

export const config = {
  matcher: [
    '/((?!_next/static|_next/image|favicon.ico|.*\\.(?:svg|png|jpg|jpeg|gif|webp)$).*)',
  ],
};
