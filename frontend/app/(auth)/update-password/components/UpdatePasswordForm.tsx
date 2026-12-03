'use client';

import React, { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';
import { Eye, EyeOff, Loader2 } from 'lucide-react';

import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { toast } from '@/components/ui/toast';
import { supabase } from '@/lib/supabase';

export default function UpdatePasswordForm() {
  const router = useRouter();
  const [password, setPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [isLoading, setIsLoading] = useState(false);
  const [isAuthorized, setIsAuthorized] = useState(false);
  const [showPassword, setShowPassword] = useState(false);
  const [showConfirmPassword, setShowConfirmPassword] = useState(false);

  useEffect(() => {
    let cancelled = false;

    const verifyAccess = async () => {
      try {
        const url = new URL(window.location.href);
        const hashParams = new URLSearchParams(window.location.hash.replace(/^#/, ''));
        const code = url.searchParams.get('code');
        const tokenHash = url.searchParams.get('token_hash');
        const typeParam = url.searchParams.get('type');
        const accessToken = hashParams.get('access_token');
        const refreshToken = hashParams.get('refresh_token');
        const errorParam = url.searchParams.get('error') || hashParams.get('error');
        const errorDesc = url.searchParams.get('error_description') || hashParams.get('error_description');

        if (errorParam) {
          toast.add({ type: 'error', title: 'Akses Ditolak', description: errorDesc || 'Link tidak valid.' });
          if (!cancelled) router.replace('/login');
          return;
        }

        if (code) {
          const { error: exchangeErr } = await supabase.auth.exchangeCodeForSession(code);
          if (exchangeErr) throw exchangeErr;
          url.searchParams.delete('code');
          window.history.replaceState({}, document.title, url.toString());
        } else if (tokenHash && typeParam === 'recovery') {
          const { error: otpErr } = await supabase.auth.verifyOtp({
            token_hash: tokenHash,
            type: 'recovery',
          });
          if (otpErr) throw otpErr;
          url.searchParams.delete('token_hash');
          url.searchParams.delete('type');
          window.history.replaceState({}, document.title, url.toString());
        } else if (accessToken && refreshToken) {
          const { error: sessErr } = await supabase.auth.setSession({
            access_token: accessToken,
            refresh_token: refreshToken,
          });
          if (sessErr) throw sessErr;
          window.history.replaceState({}, document.title, url.pathname + url.search);
        }

        const { data: { session } } = await supabase.auth.getSession();

        if (!session) {
          toast.add({ type: 'error', title: 'Akses Ditolak', description: 'Link tidak valid atau kadaluarsa. Silakan minta link reset password baru.' });
          if (!cancelled) router.replace('/forgot-password');
          return;
        }

        if (!cancelled) setIsAuthorized(true);
      } catch (err: unknown) {
        if (!cancelled) {
          const msg = err instanceof Error ? err.message : 'Link reset password ini sudah tidak berlaku. Silakan minta link baru.';
          toast.add({ type: 'error', title: 'Gagal Verifikasi', description: msg });
          router.replace('/forgot-password');
        }
      }
    };

    verifyAccess();
    return () => { cancelled = true; };
  }, [router]);

  const handleUpdatePassword = async (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault();

    if (!password || !confirmPassword) {
      return toast.add({ type: 'error', title: 'Kolom Kosong', description: 'Harap isi kata sandi baru dan konfirmasinya.' });
    }
    if (password.length < 8) {
      return toast.add({ type: 'error', title: 'Kata Sandi Lemah', description: 'Kata sandi harus terdiri dari minimal 8 karakter.' });
    }
    if (password !== confirmPassword) {
      return toast.add({ type: 'error', title: 'Kata Sandi Tidak Cocok', description: 'Kata sandi baru dan konfirmasi kata sandi tidak sama.' });
    }

    setIsLoading(true);
    const { error } = await supabase.auth.updateUser({ password });

    if (error) {
      toast.add({ type: 'error', title: 'Gagal Mengubah Sandi', description: error.message || 'Gagal mengubah kata sandi. Silakan coba lagi.' });
      setIsLoading(false);
      return;
    }

    toast.add({ type: 'success', title: 'Berhasil!', description: 'Kata sandi Anda telah diperbarui. Silakan login kembali.' });
    setPassword('');
    setConfirmPassword('');
    setTimeout(() => router.replace('/login'), 1000);
  };

  if (!isAuthorized) {
    return (
      <div className="flex flex-col items-center justify-center p-10">
        <Loader2 className="h-8 w-8 animate-spin text-gray-500" />
        <p className="mt-4 text-sm text-gray-500">Memverifikasi akses keamanan...</p>
      </div>
    );
  }

  return (
    <div className="relative w-full max-w-md overflow-hidden rounded-2xl border border-gray-100 bg-white p-6 shadow-xl md:p-8">
      <div className="mb-8 text-center">
        <h1 className="mb-2 text-2xl font-bold">Buat Kata Sandi Baru</h1>
        <p className="text-sm text-gray-500">Silakan masukkan kata sandi baru untuk akun Anda.</p>
      </div>

      <form className="space-y-5" onSubmit={handleUpdatePassword}>
        <div className="space-y-2">
          <Label htmlFor="password">Kata Sandi Baru</Label>
          <div className="relative">
            <Input id="password" name="password" type={showPassword ? 'text' : 'password'} placeholder="Minimal 8 karakter" value={password} onChange={(e) => setPassword(e.target.value)} disabled={isLoading} autoComplete="new-password" className="pr-10" />
            <button type="button" onClick={() => setShowPassword(!showPassword)} className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600 transition-colors" tabIndex={-1}>
              {showPassword ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
            </button>
          </div>
        </div>

        <div className="space-y-2">
          <Label htmlFor="confirmPassword">Konfirmasi Kata Sandi</Label>
          <div className="relative">
            <Input id="confirmPassword" name="confirmPassword" type={showConfirmPassword ? 'text' : 'password'} placeholder="Ketik ulang kata sandi baru" value={confirmPassword} onChange={(e) => setConfirmPassword(e.target.value)} disabled={isLoading} autoComplete="new-password" className="pr-10" />
            <button type="button" onClick={() => setShowConfirmPassword(!showConfirmPassword)} className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600 transition-colors" tabIndex={-1}>
              {showConfirmPassword ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
            </button>
          </div>
        </div>

        <Button type="submit" disabled={isLoading} className="mt-4 w-full bg-black text-white hover:bg-gray-800">
          {isLoading ? <><Loader2 className="mr-2 h-5 w-5 animate-spin" /> Menyimpan...</> : 'Simpan Kata Sandi'}
        </Button>
      </form>
    </div>
  );
}
