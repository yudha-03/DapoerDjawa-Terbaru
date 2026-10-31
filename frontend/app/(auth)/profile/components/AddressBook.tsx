'use client';

import { useCallback, useEffect, useState } from 'react';
import { Loader2, MapPin, Pencil, Plus, Star, Trash2 } from 'lucide-react';

import { supabase } from '@/lib/supabase';
import { toast } from '@/components/ui/toast';
import { useConfirm } from '@/components/ui/ConfirmDialog';
import { Button } from '@/components/ui/button';

type Address = {
  id: string;
  label: string;
  recipient_name: string;
  phone: string;
  street: string;
  postal_code: string;
  destination_id: string;
  destination_label: string;
  is_default: boolean;
};

type FormData = Omit<Address, 'id' | 'is_default'>;

const emptyForm: FormData = {
  label: 'Rumah',
  recipient_name: '',
  phone: '',
  street: '',
  postal_code: '',
  destination_id: '',
  destination_label: '',
};

export default function AddressBook() {
  const confirm = useConfirm();
  const [addresses, setAddresses] = useState<Address[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [showForm, setShowForm] = useState(false);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [form, setForm] = useState<FormData>(emptyForm);
  const [isSaving, setIsSaving] = useState(false);
  const [userId, setUserId] = useState<string | null>(null);

  const loadAddresses = useCallback(async () => {
    const { data: { user } } = await supabase.auth.getUser();
    if (!user) return;
    setUserId(user.id);
    const { data, error } = await supabase
      .from('addresses')
      .select('*')
      .eq('user_id', user.id)
      .order('is_default', { ascending: false })
      .order('created_at', { ascending: false });
    if (!error) setAddresses((data as Address[]) || []);
    setIsLoading(false);
  }, []);

  useEffect(() => { loadAddresses(); }, [loadAddresses]);

  const handleEdit = (addr: Address) => {
    setEditingId(addr.id);
    setForm({
      label: addr.label,
      recipient_name: addr.recipient_name,
      phone: addr.phone,
      street: addr.street,
      postal_code: addr.postal_code,
      destination_id: addr.destination_id,
      destination_label: addr.destination_label,
    });
    setShowForm(true);
  };

  const handleAdd = () => {
    setEditingId(null);
    setForm(emptyForm);
    setShowForm(true);
  };

  const handleCancel = () => {
    setShowForm(false);
    setEditingId(null);
    setForm(emptyForm);
  };

  const handleSave = async () => {
    if (!userId) return;
    if (!form.recipient_name.trim() || !form.phone.trim() || !form.street.trim() || !form.postal_code.trim() || !form.destination_label.trim()) {
      toast.add({ type: 'error', title: 'Semua kolom wajib diisi' });
      return;
    }

    setIsSaving(true);
    try {
      if (editingId) {
        const { error } = await supabase
          .from('addresses')
          .update({ ...form, updated_at: new Date().toISOString() })
          .eq('id', editingId)
          .eq('user_id', userId);
        if (error) throw error;
        toast.add({ type: 'success', title: 'Alamat berhasil diperbarui' });
      } else {
        const isFirst = addresses.length === 0;
        const { error } = await supabase
          .from('addresses')
          .insert({ ...form, user_id: userId, is_default: isFirst });
        if (error) throw error;
        toast.add({ type: 'success', title: 'Alamat berhasil ditambahkan' });
      }
      handleCancel();
      await loadAddresses();
    } catch {
      toast.add({ type: 'error', title: 'Gagal menyimpan alamat' });
    } finally {
      setIsSaving(false);
    }
  };

  const handleDelete = async (id: string) => {
    const confirmed = await confirm({
      title: 'Hapus Alamat?',
      description: 'Alamat yang dihapus tidak dapat dikembalikan.',
      confirmLabel: 'Hapus',
      variant: 'danger',
    });
    if (!confirmed) return;
    const { error } = await supabase.from('addresses').delete().eq('id', id).eq('user_id', userId!);
    if (error) {
      toast.add({ type: 'error', title: 'Gagal menghapus alamat' });
      return;
    }
    toast.add({ type: 'success', title: 'Alamat dihapus' });
    await loadAddresses();
  };

  const handleSetDefault = async (id: string) => {
    if (!userId) return;
    try {
      await supabase.from('addresses').update({ is_default: false }).eq('user_id', userId);
      const { error } = await supabase.from('addresses').update({ is_default: true }).eq('id', id).eq('user_id', userId);
      if (error) throw error;
      toast.add({ type: 'success', title: 'Alamat utama diperbarui' });
    } catch {
      toast.add({ type: 'error', title: 'Gagal mengubah alamat utama' });
    }
    await loadAddresses();
  };

  if (isLoading) {
    return (
      <div className="w-full max-w-md rounded-3xl border border-gray-100 bg-white p-6 shadow-xl md:p-8 animate-shimmer">
        <div className="h-6 w-40 rounded bg-gray-200 mb-4" />
        <div className="space-y-3">
          {[1, 2].map((i) => <div key={i} className="h-20 rounded-xl bg-gray-100" />)}
        </div>
      </div>
    );
  }

  return (
    <div className="w-full max-w-md rounded-3xl border border-gray-100 bg-white p-6 shadow-xl md:p-8">
      <div className="flex items-center justify-between mb-6">
        <div className="flex items-center gap-2">
          <MapPin className="h-5 w-5 text-gray-700" />
          <h2 className="text-lg font-bold text-gray-900">Buku Alamat</h2>
        </div>
        {!showForm && (
          <Button onClick={handleAdd} size="sm" className="bg-black text-white hover:bg-gray-800 gap-1.5 rounded-xl text-xs">
            <Plus className="h-3.5 w-3.5" /> Tambah
          </Button>
        )}
      </div>

      {showForm && (
        <div className="mb-6 space-y-3 rounded-2xl border border-gray-200 bg-gray-50 p-4">
          <div>
            <label className="text-xs font-semibold text-gray-500">Label Alamat</label>
            <div className="flex gap-2 mt-1">
              {['Rumah', 'Kantor', 'Lainnya'].map((l) => (
                <button key={l} onClick={() => setForm({ ...form, label: l })} className={`rounded-lg px-3 py-1.5 text-xs font-semibold transition ${form.label === l ? 'bg-black text-white' : 'bg-white border border-gray-300 text-gray-700 hover:bg-gray-100'}`}>
                  {l}
                </button>
              ))}
            </div>
          </div>
          <div>
            <label className="text-xs font-semibold text-gray-500">Nama Penerima</label>
            <input value={form.recipient_name} onChange={(e) => setForm({ ...form, recipient_name: e.target.value })} className="mt-1 w-full rounded-lg border border-gray-300 px-3 py-2 text-sm focus:border-black focus:outline-none focus:ring-1 focus:ring-black" placeholder="Nama lengkap penerima" />
          </div>
          <div>
            <label className="text-xs font-semibold text-gray-500">Nomor HP</label>
            <input value={form.phone} onChange={(e) => setForm({ ...form, phone: e.target.value })} className="mt-1 w-full rounded-lg border border-gray-300 px-3 py-2 text-sm focus:border-black focus:outline-none focus:ring-1 focus:ring-black" placeholder="08xxxxxxxxxx" />
          </div>
          <div>
            <label className="text-xs font-semibold text-gray-500">Alamat Lengkap</label>
            <textarea value={form.street} onChange={(e) => setForm({ ...form, street: e.target.value })} rows={2} className="mt-1 w-full rounded-lg border border-gray-300 px-3 py-2 text-sm focus:border-black focus:outline-none focus:ring-1 focus:ring-black resize-none" placeholder="Jl. Merdeka No. 123, RT/RW..." />
          </div>
          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="text-xs font-semibold text-gray-500">Kode Pos</label>
              <input value={form.postal_code} onChange={(e) => setForm({ ...form, postal_code: e.target.value })} maxLength={5} className="mt-1 w-full rounded-lg border border-gray-300 px-3 py-2 text-sm focus:border-black focus:outline-none focus:ring-1 focus:ring-black" placeholder="76114" />
            </div>
            <div>
              <label className="text-xs font-semibold text-gray-500">Kecamatan/Kota</label>
              <input value={form.destination_label} onChange={(e) => setForm({ ...form, destination_label: e.target.value })} className="mt-1 w-full rounded-lg border border-gray-300 px-3 py-2 text-sm focus:border-black focus:outline-none focus:ring-1 focus:ring-black" placeholder="Balikpapan Selatan" />
            </div>
          </div>
          <div className="flex gap-2 pt-2">
            <Button onClick={handleSave} disabled={isSaving} className="flex-1 bg-black text-white hover:bg-gray-800 rounded-xl text-sm">
              {isSaving ? <Loader2 className="h-4 w-4 animate-spin" /> : editingId ? 'Simpan Perubahan' : 'Tambah Alamat'}
            </Button>
            <Button onClick={handleCancel} variant="outline" className="rounded-xl text-sm">Batal</Button>
          </div>
        </div>
      )}

      {addresses.length === 0 && !showForm ? (
        <div className="text-center py-8">
          <MapPin className="mx-auto h-10 w-10 text-gray-300 mb-3" />
          <p className="text-sm text-gray-500">Belum ada alamat tersimpan.</p>
          <p className="text-xs text-gray-400 mt-1">Tambahkan alamat untuk mempercepat checkout.</p>
        </div>
      ) : (
        <div className="space-y-3">
          {addresses.map((addr) => (
            <div key={addr.id} className={`rounded-xl border p-4 transition ${addr.is_default ? 'border-black bg-gray-50' : 'border-gray-200 bg-white hover:border-gray-300'}`}>
              <div className="flex items-start justify-between gap-2 mb-2">
                <div className="flex items-center gap-2">
                  <span className="rounded-md bg-gray-100 px-2 py-0.5 text-xs font-bold text-gray-700">{addr.label}</span>
                  {addr.is_default && (
                    <span className="flex items-center gap-1 rounded-md bg-amber-100 px-2 py-0.5 text-xs font-bold text-amber-700">
                      <Star className="h-3 w-3" /> Utama
                    </span>
                  )}
                </div>
                <div className="flex items-center gap-1">
                  {!addr.is_default && (
                    <button onClick={() => handleSetDefault(addr.id)} className="rounded-md p-1 text-gray-400 hover:bg-gray-100 hover:text-amber-600" title="Jadikan alamat utama">
                      <Star className="h-3.5 w-3.5" />
                    </button>
                  )}
                  <button onClick={() => handleEdit(addr)} className="rounded-md p-1 text-gray-400 hover:bg-gray-100 hover:text-gray-600">
                    <Pencil className="h-3.5 w-3.5" />
                  </button>
                  <button onClick={() => handleDelete(addr.id)} className="rounded-md p-1 text-gray-400 hover:bg-red-50 hover:text-red-500">
                    <Trash2 className="h-3.5 w-3.5" />
                  </button>
                </div>
              </div>
              <p className="text-sm font-semibold text-gray-900">{addr.recipient_name}</p>
              <p className="text-xs text-gray-500 mt-0.5">{addr.phone}</p>
              <p className="text-xs text-gray-600 mt-1 leading-relaxed">{addr.street}, {addr.destination_label} {addr.postal_code}</p>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
