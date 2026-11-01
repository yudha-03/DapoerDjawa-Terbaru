'use client';

import React, { useCallback, useEffect, useState } from 'react';
import Image from 'next/image';
import { useRouter } from 'next/navigation';
import { Check, Eye, EyeOff, Key, Loader2, LogOut, Mail, Pencil, Phone, Shield, User, X } from 'lucide-react';
import type { User as SupabaseUser } from '@supabase/supabase-js';

import { supabase } from '@/lib/supabase';
import { sanitizeInput } from '@/lib/sanitize';
import { toast } from '@/components/ui/toast';
import { Button } from '@/components/ui/button';

type UserData = {
  name: string;
  email: string;
  role: string;
  phone: string;
  photoURL?: string;
};

export default function UserProfile() {
  const router = useRouter();
  const [userData, setUserData] = useState<UserData | null>(null);
  const [isLoading, setIsLoading] = useState(true);
  const [isLoggingOut, setIsLoggingOut] = useState(false);
  const [editField, setEditField] = useState<'name' | 'phone' | null>(null);
  const [editValue, setEditValue] = useState('');
  const [isSaving, setIsSaving] = useState(false);
  const [userId, setUserId] = useState<string | null>(null);
  const [showPasswordForm, setShowPasswordForm] = useState(false);
  const [newPassword, setNewPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [showNewPw, setShowNewPw] = useState(false);
  const [showConfirmPw, setShowConfirmPw] = useState(false);
  const [isSavingPassword, setIsSavingPassword] = useState(false);

  const loadUserProfile = useCallback(async (user: SupabaseUser) => {
    if (!user.email) return;
    try {
      const { data } = await supabase
        .from('users')
        .select('role, nama_user, no_hp')
        .eq('id_user', user.id)
        .maybeSingle();
      setUserId(user.id);
      setUserData({
        name: data?.nama_user || user.user_metadata?.full_name || user.user_metadata?.name || user.email?.split('@')[0] || 'Pengguna DapoerDjawa',
        email: user.email,
        role: data?.role || 'user',
        phone: data?.no_hp || '',
        photoURL: user.user_metadata?.avatar_url || user.user_metadata?.picture,
      });
    } catch {
      setUserData(null);
    } finally {
      setIsLoading(false);
    }
  }, []);

  useEffect(() => {
    let isMounted = true;

    const initAuth = async () => {
      const { data: { session } } = await supabase.auth.getSession();
      if (!isMounted) return;
      if (session?.user) {
        await loadUserProfile(session.user);
      } else {
        setIsLoading(false);
        router.replace('/login');
      }
    };

    initAuth();

    const { data: { subscription } } = supabase.auth.onAuthStateChange((_event, session) => {
      if (!isMounted) return;
      if (!session?.user) {
        setIsLoading(false);
        return router.replace('/login');
      }
      setTimeout(() => { if (isMounted) loadUserProfile(session.user); }, 0);
    });

    return () => {
      isMounted = false;
      subscription.unsubscribe();
    };
  }, [router, loadUserProfile]);

  const handleStartEdit = (field: 'name' | 'phone') => {
    setEditField(field);
    setEditValue(field === 'name' ? (userData?.name || '') : (userData?.phone || ''));
  };

  const handleCancelEdit = () => {
    setEditField(null);
    setEditValue('');
  };

  const handleSaveEdit = async () => {
    if (!userId || !editField) return;
    const trimmed = editValue.trim();
    if (editField === 'name' && !trimmed) {
      toast.add({ type: 'error', title: 'Nama tidak boleh kosong' });
      return;
    }

    setIsSaving(true);
    try {
      const updateData = editField === 'name'
        ? { nama_user: sanitizeInput(trimmed) }
        : { no_hp: trimmed || null };

      const { error } = await supabase
        .from('users')
        .update(updateData)
        .eq('id_user', userId);

      if (error) throw error;

      setUserData((prev) => prev ? {
        ...prev,
        ...(editField === 'name' ? { name: trimmed } : { phone: trimmed }),
      } : null);

      toast.add({ type: 'success', title: `${editField === 'name' ? 'Nama' : 'Nomor HP'} berhasil diperbarui` });
      setEditField(null);
      setEditValue('');
    } catch {
      toast.add({ type: 'error', title: 'Gagal menyimpan perubahan' });
    } finally {
      setIsSaving(false);
    }
  };

  const handleChangePassword = async () => {
    if (!newPassword.trim()) {
      toast.add({ type: 'error', title: 'Kata sandi baru tidak boleh kosong' });
      return;
    }
    if (newPassword.length < 8) {
      toast.add({ type: 'error', title: 'Kata sandi minimal 8 karakter' });
      return;
    }
    if (newPassword !== confirmPassword) {
      toast.add({ type: 'error', title: 'Konfirmasi kata sandi tidak cocok' });
      return;
    }
    setIsSavingPassword(true);
    try {
      const { error } = await supabase.auth.updateUser({ password: newPassword });
      if (error) throw error;
      toast.add({ type: 'success', title: 'Kata sandi berhasil diubah' });
      setShowPasswordForm(false);
      setNewPassword('');
      setConfirmPassword('');
    } catch {
      toast.add({ type: 'error', title: 'Gagal mengubah kata sandi. Coba logout dan login ulang terlebih dahulu.' });
    } finally {
      setIsSavingPassword(false);
    }
  };

  const handleLogout = async () => {
    if (isLoggingOut) return;
    setIsLoggingOut(true);
    const { error } = await supabase.auth.signOut();
    if (error) {
      toast.add({ type: 'error', title: 'Gagal Keluar', description: 'Terjadi kesalahan saat logout. Silakan coba lagi.' });
      setIsLoggingOut(false);
      return;
    }
    toast.add({ type: 'success', title: 'Berhasil Keluar', description: 'Anda telah keluar dari akun.' });
    router.replace('/login');
  };

  const getRoleBadgeStyle = (role: string) => {
    const r = role.toLowerCase();
    if (r === 'owner') return 'border-purple-200 bg-purple-50 text-purple-700';
    if (r === 'admin') return 'border-red-200 bg-red-50 text-red-600';
    return 'border-green-200 bg-green-50 text-green-600';
  };

  if (isLoading) {
    return (
      <div className="w-full max-w-md rounded-3xl border border-gray-100 bg-white p-6 shadow-xl md:p-8 animate-shimmer">
        <div className="mb-8 text-center">
          <div className="mx-auto mb-4 h-24 w-24 rounded-full bg-gray-200" />
          <div className="mx-auto mb-3 h-6 w-48 rounded-md bg-gray-200" />
          <div className="mx-auto h-4 w-64 max-w-full rounded-md bg-gray-100" />
        </div>
        <div className="mb-8 space-y-4 rounded-2xl border border-gray-100 bg-gray-50 p-5">
          {[1, 2, 3, 4].map((i) => (
            <div key={i} className="flex items-center gap-4 border-b border-gray-200 pb-3 last:border-0 last:pb-0">
              <div className="h-5 w-5 shrink-0 rounded-full bg-gray-200" />
              <div className="flex-1 space-y-2">
                <div className="h-3 w-24 rounded bg-gray-200" />
                <div className="h-5 w-40 rounded bg-gray-200" />
              </div>
            </div>
          ))}
        </div>
        <div className="h-14 w-full rounded-xl bg-gray-200" />
      </div>
    );
  }

  if (!userData) {
    return (
      <div className="flex flex-col items-center justify-center p-10">
        <p className="mb-4 text-sm text-gray-500">Sesi login tidak ditemukan.</p>
        <Button onClick={() => router.replace('/login')} className="bg-black text-white hover:bg-gray-800">Kembali ke Login</Button>
      </div>
    );
  }

  const renderField = (
    icon: React.ReactNode,
    label: string,
    value: string,
    field?: 'name' | 'phone',
    hasBorder = true,
  ) => {
    const isEditing = editField === field;
    return (
      <div className={`flex items-center gap-4 ${hasBorder ? 'border-b border-gray-200 pb-3' : ''}`}>
        <div className="shrink-0 text-gray-400">{icon}</div>
        <div className="min-w-0 flex-1">
          <p className="text-xs font-bold uppercase tracking-wider text-gray-400">{label}</p>
          {isEditing ? (
            <div className="mt-1 flex items-center gap-2">
              <input
                type={field === 'phone' ? 'tel' : 'text'}
                value={editValue}
                onChange={(e) => setEditValue(e.target.value)}
                onKeyDown={(e) => { if (e.key === 'Enter') handleSaveEdit(); if (e.key === 'Escape') handleCancelEdit(); }}
                className="flex-1 rounded-lg border border-gray-300 px-3 py-1.5 text-sm font-semibold text-gray-900 focus:border-amber-500 focus:outline-none focus:ring-1 focus:ring-amber-500"
                placeholder={field === 'phone' ? '08xxxxxxxxxx' : 'Masukkan nama'}
                autoFocus
              />
              <button onClick={handleSaveEdit} disabled={isSaving} className="rounded-lg bg-amber-600 p-1.5 text-white transition hover:bg-amber-700 disabled:opacity-50">
                {isSaving ? <Loader2 className="h-4 w-4 animate-spin" /> : <Check className="h-4 w-4" />}
              </button>
              <button onClick={handleCancelEdit} className="rounded-lg bg-gray-200 p-1.5 text-gray-600 transition hover:bg-gray-300">
                <X className="h-4 w-4" />
              </button>
            </div>
          ) : (
            <div className="mt-0.5 flex items-center gap-2">
              <p className={`text-base font-${field ? 'bold' : 'semibold'} ${value ? 'text-gray-900' : 'text-gray-400 italic'} ${!field ? 'break-all' : 'wrap-break-word'}`}>
                {value || (field === 'phone' ? 'Belum diatur' : value)}
              </p>
              {field && (
                <button onClick={() => handleStartEdit(field)} className="rounded-md p-1 text-gray-400 transition hover:bg-gray-100 hover:text-gray-600">
                  <Pencil className="h-3.5 w-3.5" />
                </button>
              )}
            </div>
          )}
        </div>
      </div>
    );
  };

  return (
    <div className="relative w-full max-w-md overflow-hidden rounded-3xl border border-gray-100 bg-white p-6 shadow-xl md:p-8">
      <div className="mb-8 text-center">
        {userData.photoURL ? (
          <div className="relative mx-auto mb-4 h-24 w-24">
            <Image src={userData.photoURL} alt={`Foto profil ${userData.name}`} fill sizes="96px" className="rounded-full border-4 border-gray-100 object-cover shadow-md" referrerPolicy="no-referrer" />
          </div>
        ) : (
          <div className="mx-auto mb-4 flex h-24 w-24 items-center justify-center rounded-full border-4 border-gray-100 bg-gray-900 text-white shadow-md">
            <User className="h-12 w-12" />
          </div>
        )}
        <h1 className="text-2xl font-extrabold tracking-tight text-gray-900">Profil Akun Anda</h1>
        <p className="mt-1 text-sm text-gray-500">Detail informasi akun DapoerDjawa aktif</p>
      </div>

      <div className="mb-8 space-y-4 rounded-2xl border border-gray-100 bg-gray-50 p-5">
        {renderField(<User className="h-5 w-5" />, 'Nama Lengkap', userData.name, 'name')}
        {renderField(<Mail className="h-5 w-5" />, 'Alamat Email', userData.email)}
        {renderField(<Phone className="h-5 w-5" />, 'Nomor HP', userData.phone, 'phone')}
        <div className="flex items-center gap-4">
          <Shield className="h-5 w-5 shrink-0 text-gray-400" />
          <div>
            <p className="text-xs font-bold uppercase tracking-wider text-gray-400">Hak Akses</p>
            <span className={`mt-1 inline-block rounded-full border px-2.5 py-0.5 text-xs font-bold capitalize ${getRoleBadgeStyle(userData.role)}`}>
              {userData.role}
            </span>
          </div>
        </div>
      </div>

      <div className="space-y-3">
        {showPasswordForm ? (
          <div className="rounded-2xl border border-gray-200 bg-gray-50 p-4 space-y-3">
            <p className="text-sm font-bold text-gray-900">Ubah Kata Sandi</p>
            <div className="relative">
              <input
                type={showNewPw ? 'text' : 'password'}
                value={newPassword}
                onChange={(e) => setNewPassword(e.target.value)}
                placeholder="Kata sandi baru (min. 8 karakter)"
                className="w-full rounded-lg border border-gray-300 px-3 py-2.5 pr-10 text-sm focus:border-black focus:outline-none focus:ring-1 focus:ring-black"
              />
              <button type="button" onClick={() => setShowNewPw(!showNewPw)} className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600">
                {showNewPw ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
              </button>
            </div>
            <div className="relative">
              <input
                type={showConfirmPw ? 'text' : 'password'}
                value={confirmPassword}
                onChange={(e) => setConfirmPassword(e.target.value)}
                placeholder="Konfirmasi kata sandi baru"
                onKeyDown={(e) => { if (e.key === 'Enter') handleChangePassword(); }}
                className="w-full rounded-lg border border-gray-300 px-3 py-2.5 pr-10 text-sm focus:border-black focus:outline-none focus:ring-1 focus:ring-black"
              />
              <button type="button" onClick={() => setShowConfirmPw(!showConfirmPw)} className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600">
                {showConfirmPw ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
              </button>
            </div>
            <div className="flex gap-2">
              <Button onClick={handleChangePassword} disabled={isSavingPassword} className="flex-1 bg-black text-white hover:bg-gray-800 rounded-xl text-sm">
                {isSavingPassword ? <Loader2 className="h-4 w-4 animate-spin" /> : 'Simpan Kata Sandi'}
              </Button>
              <Button onClick={() => { setShowPasswordForm(false); setNewPassword(''); setConfirmPassword(''); }} variant="outline" className="rounded-xl text-sm">
                Batal
              </Button>
            </div>
          </div>
        ) : (
          <Button onClick={() => setShowPasswordForm(true)} variant="outline" className="flex w-full items-center justify-center gap-2 rounded-xl py-6 text-base font-bold border-gray-300 hover:bg-gray-50">
            <Key className="h-5 w-5" /> Ubah Kata Sandi
          </Button>
        )}
        <Button onClick={handleLogout} variant="destructive" disabled={isLoggingOut} className="flex w-full items-center justify-center gap-2 rounded-xl py-6 text-base font-bold">
          {isLoggingOut ? <><Loader2 className="h-5 w-5 animate-spin" /> Keluar...</> : <><LogOut className="h-5 w-5" /> Keluar dari Akun</>}
        </Button>
      </div>
    </div>
  );
}
