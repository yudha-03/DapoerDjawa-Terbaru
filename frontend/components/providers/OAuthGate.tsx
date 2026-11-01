'use client';

import { useEffect, useState } from 'react';
import { usePathname, useRouter } from 'next/navigation';
import { Loader2 } from 'lucide-react';

import { supabase } from '@/lib/supabase';

/**
 * Blocks all page content when a Supabase auth session exists
 * but the user has NOT completed OTP verification (no row in public.users).
 * Redirects them to /auth/verify instead.
 */
export default function OAuthGate({ children }: { children: React.ReactNode }) {
  const router = useRouter();
  const pathname = usePathname();
  const [gate, setGate] = useState<'checking' | 'pass' | 'block'>('checking');

  useEffect(() => {
    let cancelled = false;

    const check = async () => {
      // Skip gate on auth pages themselves
      if (pathname.startsWith('/auth/')) {
        setGate('pass');
        return;
      }

      const { data: { session } } = await supabase.auth.getSession();
      if (!session?.user) {
        // No session = not logged in, nothing to gate
        if (!cancelled) setGate('pass');
        return;
      }

      // Has Supabase session - check if user completed OTP (has row in public.users)
      const { data: profile } = await supabase
        .from('users')
        .select('id_user')
        .eq('id_user', session.user.id)
        .maybeSingle();

      if (cancelled) return;

      if (profile) {
        // Verified user, let through
        setGate('pass');
      } else {
        // Unverified OAuth user - block and redirect
        setGate('block');
        router.replace('/auth/verify');
      }
    };

    check();

    // Also listen for auth changes (Google OAuth sets session async via hash)
    const { data: { subscription } } = supabase.auth.onAuthStateChange(() => {
      check();
    });

    return () => {
      cancelled = true;
      subscription.unsubscribe();
    };
  }, [pathname, router]);

  if (gate === 'checking') {
    return null; // Don't flash content while checking
  }

  if (gate === 'block') {
    return (
      <div className="flex min-h-screen items-center justify-center">
        <Loader2 className="h-8 w-8 animate-spin text-gray-400" />
      </div>
    );
  }

  return <>{children}</>;
}
