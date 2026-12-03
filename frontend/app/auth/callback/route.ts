import { NextRequest, NextResponse } from 'next/server';
import { createServerClient } from '@supabase/ssr';

export async function GET(request: NextRequest) {
  const requestUrl = new URL(request.url);
  const code = requestUrl.searchParams.get('code');
  const next = requestUrl.searchParams.get('next') || '/update-password';

  if (code) {
    const supabase = createServerClient(
      process.env.NEXT_PUBLIC_SUPABASE_URL!,
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
      {
        cookies: {
          getAll() {
            return request.cookies.getAll();
          },
          setAll(cookiesToSet) {
            cookiesToSet.forEach(({ name, value, options }) => {
              request.cookies.set(name, value);
            });
          },
        },
      },
    );

    const { error } = await supabase.auth.exchangeCodeForSession(code);

    if (!error) {
      // Create response with updated cookies
      const response = NextResponse.redirect(new URL(next, requestUrl.origin));
      
      // Apply cookies to response
      const updatedCookies = request.cookies.getAll();
      updatedCookies.forEach(({ name, value }) => {
        response.cookies.set(name, value, {
          path: '/',
          httpOnly: true,
          secure: process.env.NODE_ENV === 'production',
          sameSite: 'lax',
        });
      });

      return response;
    }
  }

  // Redirect to error page if code exchange fails
  return NextResponse.redirect(new URL('/forgot-password?error=auth_failed', requestUrl.origin));
}
