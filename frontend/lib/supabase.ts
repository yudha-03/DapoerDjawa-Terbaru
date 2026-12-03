import { createBrowserClient } from '@supabase/ssr';

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseAnonKey) {
  throw new Error('Missing NEXT_PUBLIC_SUPABASE_URL or NEXT_PUBLIC_SUPABASE_ANON_KEY environment variables.');
}

export const supabase = createBrowserClient(supabaseUrl, supabaseAnonKey, {
  cookies: {
    getAll() {
      return document.cookie.split('; ').map(cookie => {
        const [name, value] = cookie.split('=');
        return { name, value: decodeURIComponent(value) };
      });
    },
    setAll(cookiesToSet) {
      cookiesToSet.forEach(({ name, value, options }) => {
        const expires = options?.maxAge 
          ? new Date(Date.now() + options.maxAge * 1000).toUTCString()
          : undefined;
        const cookieString = [
          `${name}=${encodeURIComponent(value)}`,
          expires ? `expires=${expires}` : undefined,
          options?.path ? `path=${options.path}` : 'path=/',
          options?.domain ? `domain=${options.domain}` : undefined,
          options?.sameSite ? `SameSite=${options.sameSite}` : 'SameSite=Lax',
          options?.secure ? 'Secure' : undefined,
        ].filter(Boolean).join('; ');
        document.cookie = cookieString;
      });
    },
  },
});
