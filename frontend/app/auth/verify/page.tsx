'use client';

import React, { Suspense, useEffect, useRef, useState } from 'react';
import { useRouter } from 'next/navigation';
import { Loader2 } from 'lucide-react';

import { Button } from '@/components/ui/button';
import { toast } from '@/components/ui/toast';
import { supabase } from '@/lib/supabase';

const OTP_LENGTH = 6;
const RESEND_COOLDOWN = 60;

function VerifyContent() {
  const router = useRouter();
  const [status, setStatus] = useState<'loading' | 'otp' | 'done'>('loading');
  const [email, setEmail] = useState('');
  const [otp, setOtp] = useState<string[]>(Array(OTP_LENGTH).fill(''));
  const [isVerifying, setIsVerifying] = useState(false);
  const [resendTimer, setResendTimer] = useState(0);
  const inputRefs = useRef<(HTMLInputElement | null)[]>([]);

  useEffect(() => {
    if (resendTimer <= 0) return;
    const interval = setInterval(() => setResendTimer((t) => t - 1), 1000);
    return () => clearInterval(interval);
  }, [resendTimer]);

  useEffect(() => {
    if (status === 'otp') inputRefs.current[0]?.focus();
  }, [status]);

  useEffect(() => {
    const init = async () => {
      const { data: { user } } = await supabase.auth.getUser();
      if (!user?.email) {
        router.replace('/login');
        return;
      }

      // Cek apakah user sudah pernah verifikasi OTP Google sebelumnya
      const { data: profile } = await supabase
        .from('users')
        .select('id_user')
        .eq('id_user', user.id)
        .maybeSingle();

      if (profile) {
        // User sudah ada di tabel users = sudah pernah verifikasi, langsung masuk
        router.replace('/');
        return;
      }

      // User baru via Google OAuth, perlu verifikasi OTP
      setEmail(user.email);

      // Kirim OTP ke email
      const { error } = await supabase.auth.signInWithOtp({
        email: user.email,
        options: { shouldCreateUser: false },
      });

      if (error) {
        toast.add({ type: 'error', title: 'Gagal Kirim OTP', description: error.message });
        // Tetap tampilkan form OTP agar bisa resend
      }

      setResendTimer(RESEND_COOLDOWN);
      setStatus('otp');
    };

    init();
  }, [router]);

  const handleOtpChange = (index: number, value: string) => {
    if (!/^\d*$/.test(value)) return;
    const digit = value.slice(-1);
    const next = [...otp];
    next[index] = digit;
    setOtp(next);
    if (digit && index < OTP_LENGTH - 1) inputRefs.current[index + 1]?.focus();
  };

  const handleOtpKeyDown = (index: number, e: React.KeyboardEvent<HTMLInputElement>) => {
    if (e.key === 'Backspace' && !otp[index] && index > 0) {
      inputRefs.current[index - 1]?.focus();
    }
  };

  const handleOtpPaste = (e: React.ClipboardEvent) => {
    e.preventDefault();
    const pasted = e.clipboardData.getData('text').replace(/\D/g, '').slice(0, OTP_LENGTH);
    if (!pasted) return;
    const next = [...otp];
    for (let i = 0; i < pasted.length; i++) next[i] = pasted[i];
    setOtp(next);
    const focusIdx = Math.min(pasted.length, OTP_LENGTH - 1);
    inputRefs.current[focusIdx]?.focus();
  };

  const handleVerify = async () => {
    const code = otp.join('');
    if (code.length !== OTP_LENGTH) {
      return toast.add({ type: 'error', title: 'Kode Tidak Lengkap', description: `Masukkan ${OTP_LENGTH} digit kode OTP.` });
    }
    setIsVerifying(true);
    const { error } = await supabase.auth.verifyOtp({
      email,
      token: code,
      type: 'email',
    });
    if (error) {
      toast.add({ type: 'error', title: 'Verifikasi Gagal', description: 'Kode OTP salah atau sudah kadaluarsa.' });
      setOtp(Array(OTP_LENGTH).fill(''));
      inputRefs.current[0]?.focus();
      setIsVerifying(false);
      return;
    }

    // Verifikasi berhasil, buat profil user di tabel users
    const { data: { user } } = await supabase.auth.getUser();
    if (user) {
      await supabase.from('users').upsert({
        id_user: user.id,
        email: user.email,
        nama_user: user.user_metadata?.full_name || user.user_metadata?.name || user.email?.split('@')[0] || 'Pengguna',
        role: 'user',
      }, { onConflict: 'id_user' });
    }

    toast.add({ type: 'success', title: 'Verifikasi Berhasil!', description: 'Selamat datang di DapoerDjawa!' });
    setStatus('done');
    setTimeout(() => router.push('/'), 1000);
  };

  const handleResend = async () => {
    if (resendTimer > 0) return;
    setIsVerifying(true);
    const { error } = await supabase.auth.signInWithOtp({
      email,
      options: { shouldCreateUser: false },
    });
    setIsVerifying(false);
    if (error) {
      toast.add({ type: 'error', title: 'Gagal Kirim Ulang', description: error.message });
      return;
    }
    toast.add({ type: 'success', title: 'Kode Terkirim!', description: 'Kode OTP baru sudah dikirim ke email kamu.' });
    setResendTimer(RESEND_COOLDOWN);
    setOtp(Array(OTP_LENGTH).fill(''));
    inputRefs.current[0]?.focus();
  };

  if (status === 'loading') {
    return (
      <div className="w-full max-w-md rounded-2xl border border-gray-100 bg-white p-8 shadow-xl text-center">
        <Loader2 className="mx-auto mb-4 h-10 w-10 animate-spin text-gray-400" />
        <h2 className="text-lg font-bold text-gray-900">Memverifikasi Akun...</h2>
        <p className="mt-2 text-sm text-gray-500">Tunggu sebentar.</p>
      </div>
    );
  }

  if (status === 'done') {
    return (
      <div className="w-full max-w-md rounded-2xl border border-gray-100 bg-white p-8 shadow-xl text-center">
        <div className="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-emerald-100">
          <svg className="h-8 w-8 text-emerald-600" fill="none" viewBox="0 0 24 24" strokeWidth={2} stroke="currentColor">
            <path strokeLinecap="round" strokeLinejoin="round" d="M4.5 12.75l6 6 9-13.5" />
          </svg>
        </div>
        <h2 className="text-xl font-bold text-gray-900">Verifikasi Berhasil!</h2>
        <p className="mt-2 text-sm text-gray-600">Mengalihkan ke halaman utama...</p>
      </div>
    );
  }

  return (
    <div className="w-full max-w-md rounded-2xl border border-gray-100 bg-white p-6 shadow-xl md:p-8">
      <div className="text-center mb-6">
        <div className="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-amber-100">
          <svg className="h-8 w-8 text-amber-600" fill="none" viewBox="0 0 24 24" strokeWidth={2} stroke="currentColor">
            <path strokeLinecap="round" strokeLinejoin="round" d="M21.75 6.75v10.5a2.25 2.25 0 01-2.25 2.25h-15a2.25 2.25 0 01-2.25-2.25V6.75m19.5 0A2.25 2.25 0 0019.5 4.5h-15a2.25 2.25 0 00-2.25 2.25m19.5 0v.243a2.25 2.25 0 01-1.07 1.916l-7.5 4.615a2.25 2.25 0 01-2.36 0L3.32 8.91a2.25 2.25 0 01-1.07-1.916V6.75" />
          </svg>
        </div>
        <h2 className="mb-1 text-xl font-bold text-gray-900">Verifikasi Email</h2>
        <p className="text-sm text-gray-500">
          Untuk keamanan akun, masukkan kode {OTP_LENGTH} digit yang dikirim ke
        </p>
        <p className="mt-1 text-sm font-bold text-gray-900">{email}</p>
      </div>

      <div className="flex justify-center gap-2 mb-6" onPaste={handleOtpPaste}>
        {otp.map((digit, i) => (
          <input
            key={i}
            ref={(el) => { inputRefs.current[i] = el; }}
            type="text"
            inputMode="numeric"
            autoComplete="one-time-code"
            maxLength={1}
            value={digit}
            onChange={(e) => handleOtpChange(i, e.target.value)}
            onKeyDown={(e) => handleOtpKeyDown(i, e)}
            disabled={isVerifying}
            aria-label={`Kode OTP digit ${i + 1}`}
            className="h-12 w-11 rounded-xl border-2 border-gray-200 text-center text-lg font-bold text-gray-900 outline-none transition-colors focus:border-black focus:ring-2 focus:ring-black/10 disabled:opacity-50"
          />
        ))}
      </div>

      <Button onClick={handleVerify} disabled={isVerifying || otp.join('').length !== OTP_LENGTH} className="w-full bg-black text-white hover:bg-gray-800">
        {isVerifying ? <Loader2 className="h-5 w-5 animate-spin" /> : 'Verifikasi'}
      </Button>

      <div className="mt-4 text-center text-sm text-gray-500">
        Tidak menerima kode?{' '}
        {resendTimer > 0 ? (
          <span className="text-gray-400">Kirim ulang dalam {resendTimer}s</span>
        ) : (
          <button onClick={handleResend} disabled={isVerifying} className="font-semibold text-black hover:underline disabled:opacity-50">
            Kirim Ulang
          </button>
        )}
      </div>

      <p className="mt-4 text-center text-[11px] text-gray-400">
        Cek folder spam apabila email tidak ditemukan di inbox.
      </p>
    </div>
  );
}

export default function VerifyPage() {
  return (
    <div className="flex min-h-screen items-center justify-center bg-gray-50 px-4 pt-20">
      <Suspense fallback={
        <div className="w-full max-w-md rounded-2xl border border-gray-100 bg-white p-8 shadow-xl text-center">
          <Loader2 className="mx-auto mb-4 h-10 w-10 animate-spin text-gray-400" />
          <h2 className="text-lg font-bold text-gray-900">Memuat...</h2>
        </div>
      }>
        <VerifyContent />
      </Suspense>
    </div>
  );
}
