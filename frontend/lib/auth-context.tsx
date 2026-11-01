'use client';

import { createContext, useContext, useEffect, useState, useCallback } from 'react';
import { supabase } from '@/lib/supabase';
import type { User } from '@supabase/supabase-js';

interface AuthState {
  user: User | null;
  role: string | null;
  loading: boolean;
}

const AuthContext = createContext<AuthState>({ user: null, role: null, loading: true });

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const [state, setState] = useState<AuthState>({ user: null, role: null, loading: true });

  const resolveUser = useCallback(async (user: User | undefined | null) => {
    if (!user) {
      setState({ user: null, role: null, loading: false });
      return;
    }

    const { data: profile } = await supabase
      .from('users')
      .select('role')
      .eq('id_user', user.id)
      .maybeSingle();

    if (!profile) {
      // Unverified OAuth user - don't treat as authenticated
      setState({ user: null, role: null, loading: false });
      return;
    }

    setState({ user, role: profile.role || 'user', loading: false });
  }, []);

  useEffect(() => {
    const init = async () => {
      const { data: { session } } = await supabase.auth.getSession();
      await resolveUser(session?.user);
    };
    init();

    const { data: { subscription } } = supabase.auth.onAuthStateChange(async (_event, session) => {
      await resolveUser(session?.user);
    });

    return () => subscription.unsubscribe();
  }, [resolveUser]);

  return <AuthContext.Provider value={state}>{children}</AuthContext.Provider>;
}

export const useAuth = () => useContext(AuthContext);
