'use client';

import React, { useEffect, useRef, useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { Eye, EyeOff, Loader2 } from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { toast } from '@/components/ui/toast';
import { supabase } from '@/lib/supabase';

const OTP_LENGTH = 6;
const RESEND_COOLDOWN = 60;

export default function SignUpForm() {
  const router = useRouter();
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [isLoading, setIsLoading] = useState(false);
  const [showPassword, setShowPassword] = useState(false);

  // OTP state
  const [step, setStep] = useState<'form' | 'otp'>('form');
  const [otp, setOtp] = useState<string[]>(Array(OTP_LENGTH).fill(''));
  const [isVerifying, setIsVerifying] = useState(false);
  const [resendTimer, setResendTimer] = useState(0);
  const inputRefs = useRef<(HTMLInputElement | null)[]>([]);

  // Resend cooldown timer
  useEffect(() => {
    if (resendTimer <= 0) return;
    const interval = setInterval(() => setResendTimer((t) => t - 1), 1000);
    return () => clearInterval(interval);
  }, [resendTimer]);

  // Auto-focus first OTP input
  useEffect(() => {
    if (step === 'otp') inputRefs.current[0]?.focus();
  }, [step]);

  const handleNameChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    if (/^[a-zA-Z\s.\-']*$/.test(e.target.value)) setName(e.target.value);
  };

  const handleSignUp = async (e: React.FormEvent) => {
    e.preventDefault();
    const cleanName = name.trim();
    const cleanEmail = email.trim().toLowerCase();
    if (!cleanName || !cleanEmail || !password) {
      return toast.add({ title: 'Pendaftaran Gagal', description: 'Semua kolom wajib diisi.', type: 'error' });
    }
    if (!/^[^@\s]+@gmail\.com$/i.test(cleanEmail)) {
      return toast.add({ title: 'Email Tidak Valid', description: 'Hanya email @gmail.com yang diperbolehkan.', type: 'error' });
    }
    if (password.length < 8) {
      return toast.add({ title: 'Password Lemah', description: 'Password minimal terdiri dari 8 karakter.', type: 'error' });
    }
    setIsLoading(true);
    const { data, error } = await supabase.auth.signUp({
      email: cleanEmail,
      password,
      options: { data: { full_name: cleanName } },
    });
    if (error) {
      const msg = error.message.toLowerCase();
      const isRegistered = msg.includes('already registered') || msg.includes('already exists');
      toast.add({
        title: isRegistered ? 'Email Sudah Terdaftar' : 'Pendaftaran Gagal',
        description: isRegistered ? 'Email ini sudah memiliki akun. Silakan langsung Login.' : error.message,
        type: 'error',
      });
      setIsLoading(false);
      return;
    }
    // Sign out immediately to prevent auto-login before email verification
    if (data?.session) await supabase.auth.signOut();
    setStep('otp');
    setResendTimer(RESEND_COOLDOWN);
    setIsLoading(false);
  };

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

  const handleVerifyOtp = async () => {
    const code = otp.join('');
    if (code.length !== OTP_LENGTH) {
      return toast.add({ title: 'Kode Tidak Lengkap', description: `Masukkan ${OTP_LENGTH} digit kode OTP.`, type: 'error' });
    }
    setIsVerifying(true);
    const { error } = await supabase.auth.verifyOtp({
      email: email.trim().toLowerCase(),
      token: code,
      type: 'signup',
    });
    if (error) {
      toast.add({ title: 'Verifikasi Gagal', description: 'Kode OTP salah atau sudah kadaluarsa. Coba lagi.', type: 'error' });
      setOtp(Array(OTP_LENGTH).fill(''));
      inputRefs.current[0]?.focus();
      setIsVerifying(false);
      return;
    }
    toast.add({ title: 'Verifikasi Berhasil!', description: 'Selamat datang di DapoerDjawa!', type: 'success' });
    setTimeout(() => router.push('/'), 1000);
  };

  const handleResendOtp = async () => {
    if (resendTimer > 0) return;
    setIsVerifying(true);
    const { error } = await supabase.auth.resend({
      type: 'signup',
      email: email.trim().toLowerCase(),
    });
    setIsVerifying(false);
    if (error) {
      toast.add({ title: 'Gagal Kirim Ulang', description: error.message, type: 'error' });
      return;
    }
    toast.add({ title: 'Kode Terkirim!', description: 'Kode OTP baru sudah dikirim ke email kamu.', type: 'success' });
    setResendTimer(RESEND_COOLDOWN);
    setOtp(Array(OTP_LENGTH).fill(''));
    inputRefs.current[0]?.focus();
  };

  const handleGoogleSignup = async () => {
    setIsLoading(true);
    const { error } = await supabase.auth.signInWithOAuth({
      provider: 'google',
      options: {
        redirectTo: `${window.location.origin}/auth/verify`,
        queryParams: { hd: 'gmail.com' },
      },
    });
    if (error) {
      toast.add({ title: 'Pendaftaran Google Gagal', description: 'Proses pendaftaran dengan Google dibatalkan atau bermasalah.', type: 'error' });
      setIsLoading(false);
    }
  };

  return (
    <div className="relative w-full max-w-md overflow-hidden rounded-2xl border border-gray-100 bg-white p-6 shadow-xl md:p-8">
      <AnimatePresence mode="wait">
      {step === 'otp' ? (
        <motion.div key="otp" initial={{ opacity: 0, x: 20 }} animate={{ opacity: 1, x: 0 }} exit={{ opacity: 0, x: 20 }} transition={{ duration: 0.25 }} className="py-2">
          <div className="text-center mb-6">
            <div className="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-amber-100">
              <svg className="h-8 w-8 text-amber-600" fill="none" viewBox="0 0 24 24" strokeWidth={2} stroke="currentColor">
                <path strokeLinecap="round" strokeLinejoin="round" d="M21.75 6.75v10.5a2.25 2.25 0 01-2.25 2.25h-15a2.25 2.25 0 01-2.25-2.25V6.75m19.5 0A2.25 2.25 0 0019.5 4.5h-15a2.25 2.25 0 00-2.25 2.25m19.5 0v.243a2.25 2.25 0 01-1.07 1.916l-7.5 4.615a2.25 2.25 0 01-2.36 0L3.32 8.91a2.25 2.25 0 01-1.07-1.916V6.75" />
              </svg>
            </div>
            <h2 className="mb-1 text-xl font-bold text-gray-900">Verifikasi Email</h2>
            <p className="text-sm text-gray-500">
              Masukkan kode {OTP_LENGTH} digit yang dikirim ke
            </p>
            <p className="mt-1 text-sm font-bold text-gray-900">{email.trim().toLowerCase()}</p>
          </div>

          <div className="flex justify-center gap-1.5 sm:gap-2 mb-6" onPaste={handleOtpPaste}>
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
                className="h-11 w-10 sm:h-12 sm:w-11 rounded-xl border-2 border-gray-200 text-center text-lg font-bold text-gray-900 outline-none transition-colors focus:border-black focus:ring-2 focus:ring-black/10 disabled:opacity-50"
              />
            ))}
          </div>

          <Button onClick={handleVerifyOtp} disabled={isVerifying || otp.join('').length !== OTP_LENGTH} className="w-full bg-black text-white hover:bg-gray-800">
            {isVerifying ? <Loader2 className="h-5 w-5 animate-spin" /> : 'Verifikasi'}
          </Button>

          <div className="mt-4 text-center text-sm text-gray-500">
            Tidak menerima kode?{' '}
            {resendTimer > 0 ? (
              <span className="text-gray-400">Kirim ulang dalam {resendTimer}s</span>
            ) : (
              <button onClick={handleResendOtp} disabled={isVerifying} className="font-semibold text-black hover:underline disabled:opacity-50">
                Kirim Ulang
              </button>
            )}
          </div>

          <div className="mt-3 text-center">
            <button onClick={() => { setStep('form'); setOtp(Array(OTP_LENGTH).fill('')); }} className="text-xs text-gray-400 hover:text-gray-600 hover:underline">
              Ganti email
            </button>
          </div>

          <p className="mt-4 text-center text-[11px] text-gray-400">
            Cek folder spam apabila email tidak ditemukan di inbox.
          </p>
        </motion.div>
      ) : (
      <motion.div key="register" initial={{ opacity: 0, x: -20 }} animate={{ opacity: 1, x: 0 }} exit={{ opacity: 0, x: -20 }} transition={{ duration: 0.25 }}>
      <div className="mb-8 text-center">
        <h1 className="mb-2 text-2xl font-bold">Buat Akun Baru</h1>
        <p className="text-sm text-gray-500">Isi data di bawah untuk membuat akun</p>
      </div>
      <form className="space-y-5" onSubmit={handleSignUp}>
        <div className="space-y-2">
          <Label htmlFor="fullname">Nama Lengkap</Label>
          <Input id="fullname" type="text" placeholder="Nama kamu" value={name} onChange={handleNameChange} disabled={isLoading} />
        </div>
        <div className="space-y-2">
          <Label htmlFor="email">Email</Label>
          <Input id="email" type="email" placeholder="email@contoh.com" value={email} onChange={(e) => setEmail(e.target.value)} disabled={isLoading} />
        </div>
        <div className="space-y-2">
          <Label htmlFor="password">Password</Label>
          <div className="relative">
            <Input id="password" type={showPassword ? 'text' : 'password'} placeholder="Minimal 8 karakter" value={password} onChange={(e) => setPassword(e.target.value)} disabled={isLoading} className="pr-10" />
            <button type="button" onClick={() => setShowPassword(!showPassword)} className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600 transition-colors" tabIndex={-1} aria-label={showPassword ? 'Sembunyikan password' : 'Tampilkan password'}>
              {showPassword ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
            </button>
          </div>
        </div>
        <Button type="submit" disabled={isLoading} className="mt-2 w-full bg-black text-white hover:bg-gray-800">
          {isLoading ? <Loader2 className="h-5 w-5 animate-spin" /> : 'Daftar'}
        </Button>
      </form>
      <div className="relative my-6 text-center text-sm">
        <div className="absolute inset-0 flex items-center">
          <div className="w-full border-t border-gray-200" />
        </div>
        <span className="relative bg-white px-3 text-gray-500">Atau</span>
      </div>
      <Button onClick={handleGoogleSignup} type="button" variant="outline" disabled={isLoading} className="flex w-full items-center justify-center gap-2">
        <svg className="h-5 w-5" viewBox="0 0 24 24">
          <path fill="#4285F4" d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" />
          <path fill="#34A853" d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" />
          <path fill="#FBBC05" d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.85-2.22.81-.62z" />
          <path fill="#EA4335" d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z" />
        </svg>
        Daftar dengan Google
      </Button>
      <div className="mt-8 text-center text-sm text-gray-600">
        Sudah punya akun?{' '}
        <Link href="/login" className="font-semibold text-black hover:underline">Masuk</Link>
      </div>
      </motion.div>
      )}
      </AnimatePresence>
    </div>
  );
}
