'use client';

import { useEffect, useState } from 'react';
import Image from 'next/image';
import { keepPreviousData, useQuery, useQueryClient } from '@tanstack/react-query';
import { supabase } from '@/lib/supabase';
import { API_URL } from '@/lib/api';
import { getStatusLabel, getStatusColorAdmin as getStatusColor } from '@/lib/constants';
import { AlertCircle, CheckCircle2, ChevronLeft, ChevronRight, Clock, Eye, Loader2, MapPin, Package, RefreshCw, Search, Truck, X } from 'lucide-react';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from '@/components/ui/table';
import { toast } from '@/components/ui/toast';
import { useConfirm } from '@/components/ui/ConfirmDialog';
import type { Order } from '@/types/dashboard';

interface TrackingHistory {
  note: string;
  status: string;
  updated_at: string;
}

interface OrdersResponse {
  success: boolean;
  data: Order[];
  pagination: {
    page: number;
    limit: number;
    total: number;
    totalPages: number;
  };
}

const ITEMS_PER_PAGE = 10;

const STATUS_FILTER_OPTIONS = [
  { value: '', label: 'Semua Status' },
  { value: 'draft', label: 'Draft' },
  { value: 'pending', label: 'Menunggu' },
  { value: 'paid', label: 'Dibayar' },
  { value: 'shipped', label: 'Dikirim' },
  { value: 'cancel_requested', label: 'Minta Pembatalan' },
  { value: 'delivered', label: 'Selesai' },
  { value: 'cancelled', label: 'Dibatalkan' },
  { value: 'refunded', label: 'Dana Dikembalikan' },
  { value: 'returned', label: 'Diretur' },
];

export default function OrdersTab() {
  const confirm = useConfirm();
  const queryClient = useQueryClient();
  const [selectedOrder, setSelectedOrder] = useState<Order | null>(null);
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [isProcessingPickup, setIsProcessingPickup] = useState(false);
  const [isCancelling, setIsCancelling] = useState(false);
  const [isMarkingDelivered, setIsMarkingDelivered] = useState(false);
  const [isTracking, setIsTracking] = useState(false);
  const [trackingData, setTrackingData] = useState<TrackingHistory[] | null>(null);
  const [currentPage, setCurrentPage] = useState(1);
  const [statusFilter, setStatusFilter] = useState('');
  const [searchInput, setSearchInput] = useState('');
  const [debouncedSearch, setDebouncedSearch] = useState('');

  useEffect(() => {
    const timer = setTimeout(() => {
      setDebouncedSearch(searchInput.trim());
      setCurrentPage(1);
    }, 350);
    return () => clearTimeout(timer);
  }, [searchInput]);

  const {
    data: ordersResult,
    isLoading,
    isFetching,
    isError,
    error,
    refetch,
  } = useQuery<OrdersResponse>({
    queryKey: ['admin-orders', currentPage, statusFilter, debouncedSearch],
    queryFn: async () => {
      const { data: { session } } = await supabase.auth.getSession();
      const params = new URLSearchParams({
        page: String(currentPage),
        limit: String(ITEMS_PER_PAGE),
      });
      if (statusFilter) params.set('status', statusFilter);
      if (debouncedSearch) params.set('search', debouncedSearch);

      const res = await fetch(`${API_URL}/admin/orders?${params.toString()}`, {
        headers: { ...(session?.access_token ? { Authorization: `Bearer ${session.access_token}` } : {}) },
      });
      if (!res.ok) {
        const errBody = await res.json().catch(() => ({}));
        throw new Error(errBody.error || errBody.message || 'Gagal memuat pesanan');
      }
      return res.json();
    },
    placeholderData: keepPreviousData,
    staleTime: 30 * 1000,
  });

  const orders = ordersResult?.data ?? [];
  const totalOrders = ordersResult?.pagination?.total ?? 0;
  const totalPages = Math.max(1, ordersResult?.pagination?.totalPages ?? 1);
  const paginatedOrders = orders;
  const activeOrder = selectedOrder
    ? orders.find((o) => o.id === selectedOrder.id) ?? selectedOrder
    : null;

  useEffect(() => {
    const channel = supabase
      .channel('realtime-admin-orders')
      .on(
        'postgres_changes',
        { event: '*', schema: 'public', table: 'orders' },
        () => {
          void queryClient.invalidateQueries({ queryKey: ['admin-orders'] });
        },
      )
      .subscribe();

    return () => {
      void supabase.removeChannel(channel);
    };
  }, [queryClient]);

  const openModal = (order: Order) => {
    setSelectedOrder(order);
    setTrackingData(null);
    setIsModalOpen(true);
    void refetch();
  };

  const closeModal = () => {
    setIsModalOpen(false);
    setSelectedOrder(null);
  };

  const handleRequestPickup = async (orderId: string) => {
    setIsProcessingPickup(true);
    const loadingToast = toast.add({ type: 'loading', title: 'Meminta pickup ke Biteship...' });
    try {
      const { data: { session: pickupSession } } = await supabase.auth.getSession();
      const res = await fetch(`${API_URL}/biteship/order`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', ...(pickupSession?.access_token ? { Authorization: `Bearer ${pickupSession.access_token}` } : {}) },
        body: JSON.stringify({ orderId }),
      });
      const result = await res.json();
      if (!res.ok) throw new Error(result.error || 'Gagal membuat pengiriman');
      const newTrackingNumber = result.tracking_number || result.resi;
      toast.close(loadingToast);
      toast.add({ type: 'success', title: `Pickup berhasil! Resi: ${newTrackingNumber}` });
      if (selectedOrder) {
        setSelectedOrder({
          ...selectedOrder,
          status: 'shipped',
          tracking_number: newTrackingNumber,
        });
      }
      await queryClient.invalidateQueries({ queryKey: ['admin-orders'] });
    } catch (error: unknown) {
      toast.close(loadingToast);
      toast.add({ type: 'error', title: error instanceof Error ? error.message : 'Gagal request pickup' });
    } finally {
      setIsProcessingPickup(false);
    }
  };

  const handleTrackPackage = async (trackingNumber: string) => {
    if (!activeOrder) return;
    setIsTracking(true);
    try {
      const { data: { session: trackSession } } = await supabase.auth.getSession();
      const res = await fetch(`${API_URL}/biteship/tracking`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', ...(trackSession?.access_token ? { Authorization: `Bearer ${trackSession.access_token}` } : {}) },
        body: JSON.stringify({
          resi: trackingNumber,
          courier: activeOrder.shipping_courier || 'jne',
        }),
      });
      const result = await res.json();
      if (!res.ok || !result.success) throw new Error(result.error || 'Gagal melacak paket');
      const history = result.history || [];
      setTrackingData(history);
      const isDelivered = history.some((item: TrackingHistory) =>
        (item.status || '').toLowerCase() === 'delivered'
      );
      if (isDelivered && activeOrder.status.toLowerCase() !== 'delivered') {
        const { data: { session: statusSession } } = await supabase.auth.getSession();
        const statusRes = await fetch(`${API_URL}/admin/orders/${activeOrder.id}/status`, {
          method: 'PATCH',
          headers: { 'Content-Type': 'application/json', ...(statusSession?.access_token ? { Authorization: `Bearer ${statusSession.access_token}` } : {}) },
          body: JSON.stringify({ status: 'delivered' }),
        });
        if (statusRes.ok) {
          toast.add({ type: 'success', title: 'Yeay! Paket ini terdeteksi sudah sampai (Delivered).' });
          setSelectedOrder((prev) => prev ? { ...prev, status: 'delivered' } : null);
        }
        await queryClient.invalidateQueries({ queryKey: ['admin-orders'] });
      }
    } catch (error: unknown) {
      toast.add({ type: 'error', title: error instanceof Error ? error.message : 'Gagal melacak paket' });
    } finally {
      setIsTracking(false);
    }
  };

  const isOrderPaid = (status: string) => {
    const s = (status || '').toLowerCase();
    return s === 'paid' || s === 'lunas' || s === 'settlement';
  };

  const isOrderCancellable = (status: string) => {
    const s = (status || '').toLowerCase();
    return s === 'draft' || s === 'pending' || s === 'paid' || s === 'lunas' || s === 'settlement' || s === 'cancel_requested';
  };

  const handleMarkDelivered = async (orderId: string) => {
    const confirmed = await confirm({
      title: 'Tandai Pesanan Selesai?',
      description: 'Pastikan paket sudah benar-benar diterima oleh pembeli.',
      confirmLabel: 'Ya, Tandai Selesai',
      variant: 'default',
    });
    if (!confirmed) return;
    setIsMarkingDelivered(true);
    try {
      const { data: { session: statusSession } } = await supabase.auth.getSession();
      const res = await fetch(`${API_URL}/admin/orders/${orderId}/status`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json', ...(statusSession?.access_token ? { Authorization: `Bearer ${statusSession.access_token}` } : {}) },
        body: JSON.stringify({ status: 'delivered' }),
      });
      const result = await res.json();
      if (!res.ok) throw new Error(result.error || result.message || 'Gagal mengubah status pesanan');
      toast.add({ type: 'success', title: 'Pesanan berhasil ditandai Selesai (Delivered)' });
      if (selectedOrder) {
        setSelectedOrder({ ...selectedOrder, status: 'delivered' });
      }
      await queryClient.invalidateQueries({ queryKey: ['admin-orders'] });
    } catch (error: unknown) {
      await queryClient.invalidateQueries({ queryKey: ['admin-orders'] });
      toast.add({ type: 'error', title: error instanceof Error ? error.message : 'Gagal mengubah status pesanan' });
    } finally {
      setIsMarkingDelivered(false);
    }
  };

  const handleCancelOrder = async (orderId: string) => {
    const isRequest = activeOrder?.status?.toLowerCase() === 'cancel_requested';
    const confirmed = await confirm({
      title: isRequest ? 'Setujui Pembatalan Pesanan?' : 'Batalkan Pesanan?',
      description: isRequest
        ? 'Pesanan akan dibatalkan dan stok akan dikembalikan apabila sudah dibayar.'
        : 'Pesanan yang dibatalkan tidak dapat dikembalikan. Stok akan dikembalikan apabila sudah dibayar.',
      confirmLabel: isRequest ? 'Ya, Setujui' : 'Ya, Batalkan',
      variant: 'danger',
    });
    if (!confirmed) return;
    setIsCancelling(true);
    try {
      const { data: { session: cancelSession } } = await supabase.auth.getSession();
      const res = await fetch(`${API_URL}/admin/orders/${orderId}/status`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json', ...(cancelSession?.access_token ? { Authorization: `Bearer ${cancelSession.access_token}` } : {}) },
        body: JSON.stringify({ status: 'cancelled' }),
      });
      const result = await res.json();
      if (!res.ok) throw new Error(result.error || result.message || 'Gagal membatalkan pesanan');
      toast.add({ type: 'success', title: 'Pesanan berhasil dibatalkan' });
      if (selectedOrder) {
        setSelectedOrder({ ...selectedOrder, status: 'cancelled' });
      }
      await queryClient.invalidateQueries({ queryKey: ['admin-orders'] });
    } catch (error: unknown) {
      await queryClient.invalidateQueries({ queryKey: ['admin-orders'] });
      toast.add({ type: 'error', title: error instanceof Error ? error.message : 'Gagal membatalkan pesanan' });
    } finally {
      setIsCancelling(false);
    }
  };

  return (
    <div className="bg-white rounded-xl shadow-sm border p-3 sm:p-6 relative">
      <div className="flex flex-col sm:flex-row sm:justify-between sm:items-center gap-3 mb-4 sm:mb-6">
        <div className="flex items-center gap-3">
          <h2 className="text-lg sm:text-2xl font-bold text-gray-800">Daftar Pesanan</h2>
          {!isLoading && (
            <span className="rounded-full bg-gray-100 px-2.5 py-0.5 text-xs font-semibold text-gray-600">
              {totalOrders.toLocaleString('id-ID')} pesanan
            </span>
          )}
          {isFetching && !isLoading && (
            <Loader2 className="w-4 h-4 animate-spin text-amber-600" aria-label="Memperbarui daftar pesanan" />
          )}
        </div>
        <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2">
          <div className="relative flex-1 sm:w-64">
            <Search className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2 pointer-events-none" />
            <input
              type="text"
              value={searchInput}
              onChange={(e) => setSearchInput(e.target.value)}
              placeholder="Cari nama, invoice, HP..."
              aria-label="Cari pesanan"
              className="w-full pl-9 pr-8 py-2 text-sm border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500"
            />
            {searchInput && (
              <button
                type="button"
                onClick={() => { setSearchInput(''); setDebouncedSearch(''); setCurrentPage(1); }}
                aria-label="Hapus pencarian"
                className="absolute right-2.5 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600"
              >
                <X className="w-3.5 h-3.5" />
              </button>
            )}
          </div>
          <select
            value={statusFilter}
            onChange={(e) => { setStatusFilter(e.target.value); setCurrentPage(1); }}
            aria-label="Filter status pesanan"
            className="border border-gray-200 rounded-lg px-3 py-2 text-sm bg-white focus:outline-none focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500"
          >
            {STATUS_FILTER_OPTIONS.map((opt) => (
              <option key={opt.value} value={opt.value}>{opt.label}</option>
            ))}
          </select>
        </div>
      </div>

      <div className="border rounded-md overflow-hidden -mx-3 sm:mx-0">
        {/* Mobile card view */}
        <div className="md:hidden divide-y">
          {isLoading ? (
            <div className="flex flex-col items-center justify-center h-32">
              <Loader2 className="w-6 h-6 animate-spin text-gray-400 mb-2" />
              <p className="text-sm text-gray-500">Memuat data pesanan...</p>
            </div>
          ) : isError ? (
            <div className="flex flex-col items-center justify-center py-12 text-center px-4">
              <AlertCircle className="w-8 h-8 text-red-500 mb-2" />
              <p className="text-sm text-red-600 mb-3">{error instanceof Error ? error.message : 'Gagal memuat pesanan'}</p>
              <Button variant="outline" size="sm" onClick={() => void refetch()} className="gap-1.5">
                <RefreshCw className="w-3.5 h-3.5" /> Coba Lagi
              </Button>
            </div>
          ) : orders.length === 0 ? (
            <div className="flex flex-col items-center justify-center py-12 text-center px-4">
              <div className="w-16 h-16 bg-amber-50 rounded-full flex items-center justify-center mb-3">
                <Package className="w-8 h-8 text-amber-400" />
              </div>
              <h4 className="text-sm font-semibold text-gray-900 mb-1">
                {debouncedSearch || statusFilter ? 'Pesanan Tidak Ditemukan' : 'Belum Ada Pesanan Masuk'}
              </h4>
              <p className="text-xs text-gray-500 max-w-xs">
                {debouncedSearch || statusFilter
                  ? 'Coba ubah kata kunci pencarian atau filter status.'
                  : 'Pesanan dari pelanggan akan muncul di sini setelah mereka melakukan transaksi.'}
              </p>
            </div>
          ) : (
            paginatedOrders.map((order) => (
              <div key={order.id} className="p-4 space-y-3 hover:bg-gray-50/50">
                <div className="flex items-start justify-between gap-2">
                  <div className="min-w-0">
                    <p className="font-semibold text-gray-900 truncate">{order.customer_name}</p>
                    <p className="text-xs text-gray-500">{order.customer_phone}</p>
                  </div>
                  <Badge className={`${getStatusColor(order.status)} text-white shrink-0`}>
                    {getStatusLabel(order.status)}
                  </Badge>
                </div>
                <div className="flex items-center justify-between text-sm">
                  <span className="text-gray-500">
                    {new Date(order.created_at).toLocaleDateString('id-ID', {
                      day: 'numeric', month: 'short', year: 'numeric'
                    })}
                  </span>
                  <span className="font-medium text-gray-900">
                    Rp {(order.grand_total || 0).toLocaleString('id-ID')}
                  </span>
                </div>
                <div className="flex items-center justify-between">
                  <span className="text-xs uppercase font-medium text-gray-500">
                    {order.shipping_courier || '-'}
                  </span>
                  <Button variant="outline" size="sm" onClick={() => openModal(order)} className="gap-1.5 text-xs">
                    <Eye className="w-3.5 h-3.5" /> Detail
                  </Button>
                </div>
              </div>
            ))
          )}
        </div>

        {/* Desktop table view */}
        <div className="hidden md:block overflow-x-auto">
        <Table>
          <TableHeader className="bg-gray-50">
            <TableRow>
              <TableHead>Tanggal</TableHead>
              <TableHead>Penerima</TableHead>
              <TableHead>Kurir</TableHead>
              <TableHead>Total Tagihan</TableHead>
              <TableHead>Status</TableHead>
              <TableHead className="text-right">Aksi</TableHead>
            </TableRow>
          </TableHeader>
          <TableBody>
            {isLoading ? (
              <TableRow>
                <TableCell colSpan={6} className="text-center h-32">
                  <Loader2 className="w-6 h-6 animate-spin mx-auto text-gray-400 mb-2" />
                  <p className="text-sm text-gray-500">Memuat data pesanan...</p>
                </TableCell>
              </TableRow>
            ) : isError ? (
              <TableRow>
                <TableCell colSpan={6} className="text-center py-12">
                  <AlertCircle className="w-8 h-8 text-red-500 mx-auto mb-2" />
                  <p className="text-sm text-red-600 mb-3">{error instanceof Error ? error.message : 'Gagal memuat pesanan'}</p>
                  <Button variant="outline" size="sm" onClick={() => void refetch()} className="gap-1.5">
                    <RefreshCw className="w-3.5 h-3.5" /> Coba Lagi
                  </Button>
                </TableCell>
              </TableRow>
            ) : orders.length === 0 ? (
              <TableRow>
                <TableCell colSpan={6} className="text-center py-12">
                  <div className="flex flex-col items-center justify-center">
                    <div className="w-16 h-16 bg-amber-50 rounded-full flex items-center justify-center mb-3">
                      <Package className="w-8 h-8 text-amber-400" />
                    </div>
                    <h4 className="text-sm font-semibold text-gray-900 mb-1">
                      {debouncedSearch || statusFilter ? 'Pesanan Tidak Ditemukan' : 'Belum Ada Pesanan Masuk'}
                    </h4>
                    <p className="text-xs text-gray-500 max-w-xs">
                      {debouncedSearch || statusFilter
                        ? 'Coba ubah kata kunci pencarian atau filter status.'
                        : 'Pesanan dari pelanggan akan muncul di sini setelah mereka melakukan transaksi.'}
                    </p>
                  </div>
                </TableCell>
              </TableRow>
            ) : (
              paginatedOrders.map((order) => (
                <TableRow key={order.id} className="hover:bg-gray-50/50">
                  <TableCell className="text-sm">
                    {new Date(order.created_at).toLocaleDateString('id-ID', {
                      day: 'numeric', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit'
                    })}
                  </TableCell>
                  <TableCell>
                    <p className="font-semibold text-gray-900">{order.customer_name}</p>
                    <p className="text-xs text-gray-500">{order.customer_phone}</p>
                  </TableCell>
                  <TableCell>
                    <span className="text-sm uppercase font-medium">{order.shipping_courier || '-'}</span>
                  </TableCell>
                  <TableCell className="font-medium text-gray-900">
                    Rp {(order.grand_total || 0).toLocaleString('id-ID')}
                  </TableCell>
                  <TableCell>
                    <Badge className={`${getStatusColor(order.status)} text-white`}>
                      {getStatusLabel(order.status)}
                    </Badge>
                  </TableCell>
                  <TableCell className="text-right">
                    <Button variant="outline" size="sm" onClick={() => openModal(order)} className="gap-2">
                      <Eye className="w-4 h-4" /> Detail
                    </Button>
                  </TableCell>
                </TableRow>
              ))
            )}
          </TableBody>
        </Table>
        </div>
      </div>

      {!isLoading && totalOrders > ITEMS_PER_PAGE && (
        <div className="flex flex-col sm:flex-row items-center justify-between gap-3 border-t pt-4 mt-4">
          <p className="text-xs sm:text-sm text-gray-500">
            Menampilkan {((currentPage - 1) * ITEMS_PER_PAGE) + 1}–{Math.min(currentPage * ITEMS_PER_PAGE, totalOrders)} dari {totalOrders.toLocaleString('id-ID')} pesanan
          </p>
          <div className="flex items-center gap-1 sm:gap-2">
            <button
              onClick={() => setCurrentPage((p) => Math.max(1, p - 1))}
              disabled={currentPage === 1}
              className="flex items-center gap-1 rounded-lg border px-2 sm:px-3 py-1.5 text-xs sm:text-sm font-medium text-gray-700 transition-colors hover:bg-gray-50 disabled:cursor-not-allowed disabled:opacity-40"
            >
              <ChevronLeft className="h-4 w-4" /> <span className="hidden sm:inline">Sebelumnya</span>
            </button>
            <div className="flex items-center gap-1">
              {Array.from({ length: totalPages }, (_, i) => i + 1)
                .filter((page) => page === 1 || page === totalPages || Math.abs(page - currentPage) <= 1)
                .reduce<(number | string)[]>((acc, page, idx, arr) => {
                  if (idx > 0 && page - (arr[idx - 1] as number) > 1) acc.push('...');
                  acc.push(page);
                  return acc;
                }, [])
                .map((page, idx) =>
                  typeof page === 'string' ? (
                    <span key={`dots-${idx}`} className="px-1 sm:px-2 text-gray-400">…</span>
                  ) : (
                    <button
                      key={page}
                      onClick={() => setCurrentPage(page)}
                      className={`h-8 w-8 rounded-lg text-xs sm:text-sm font-medium transition-colors ${
                        currentPage === page
                          ? 'bg-amber-600 text-white'
                          : 'text-gray-600 hover:bg-gray-100'
                      }`}
                    >
                      {page}
                    </button>
                  )
                )}
            </div>
            <button
              onClick={() => setCurrentPage((p) => Math.min(totalPages, p + 1))}
              disabled={currentPage === totalPages}
              className="flex items-center gap-1 rounded-lg border px-2 sm:px-3 py-1.5 text-xs sm:text-sm font-medium text-gray-700 transition-colors hover:bg-gray-50 disabled:cursor-not-allowed disabled:opacity-40"
            >
              <span className="hidden sm:inline">Selanjutnya</span> <ChevronRight className="h-4 w-4" />
            </button>
          </div>
        </div>
      )}

      {isModalOpen && activeOrder && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-2 sm:p-4">
          <div className="bg-white rounded-2xl w-full max-w-2xl max-h-[90vh] flex flex-col shadow-xl">
            <div className="p-4 sm:p-6 border-b flex justify-between items-center bg-gray-50 rounded-t-2xl">
              <div className="min-w-0 flex-1">
                <h3 className="text-base sm:text-lg font-bold text-gray-900 flex items-center gap-2">
                  <Package className="w-5 h-5 text-gray-500 shrink-0" />
                  Detail Pesanan
                </h3>
                <p className="text-[10px] sm:text-xs text-gray-500 mt-1 font-mono truncate">ID: {activeOrder.id}</p>
              </div>
              <Badge className={`${getStatusColor(activeOrder.status)} text-white px-3 py-1 text-sm`}>
                {getStatusLabel(activeOrder.status)}
              </Badge>
            </div>

            <div className="p-4 sm:p-6 overflow-y-auto space-y-4 sm:space-y-6">
              <div className="grid grid-cols-1 md:grid-cols-2 gap-6 bg-gray-50 p-4 rounded-xl border">
                <div>
                  <h4 className="text-xs font-bold text-gray-400 uppercase tracking-wider mb-2">Penerima</h4>
                  <p className="font-semibold text-gray-900">{activeOrder.customer_name}</p>
                  <p className="text-sm text-gray-600">{activeOrder.customer_phone}</p>
                </div>
                <div>
                  <h4 className="text-xs font-bold text-gray-400 uppercase tracking-wider mb-2 flex items-center gap-1">
                    <MapPin className="w-3 h-3" /> Alamat Pengiriman
                  </h4>
                  <p className="text-sm text-gray-600 leading-relaxed">
                    {activeOrder.shipping_address}<br/>
                    <span className="font-medium text-gray-800">{activeOrder.shipping_city}</span>
                  </p>
                </div>
              </div>

              <div className="bg-blue-50/50 p-3 sm:p-4 rounded-xl border border-blue-100 flex flex-col gap-3 sm:gap-4">
                <div>
                  <h4 className="text-xs font-bold text-blue-400 uppercase tracking-wider mb-1 flex items-center gap-1">
                    <Truck className="w-3 h-3" /> Ekspedisi
                  </h4>
                  <p className="font-bold text-blue-900 uppercase">{activeOrder.shipping_courier || 'Belum dipilih'}</p>
                  {activeOrder.tracking_number && (
                    <p className="text-sm font-mono text-blue-700 mt-1 break-all">Resi: {activeOrder.tracking_number}</p>
                  )}
                </div>
                <div className="flex flex-wrap gap-2">
                {isOrderPaid(activeOrder.status) && (
                  <Button
                    onClick={() => handleRequestPickup(activeOrder.id)}
                    disabled={isProcessingPickup}
                    className="bg-blue-600 hover:bg-blue-700 text-white gap-2"
                  >
                    {isProcessingPickup ? <Loader2 className="w-4 h-4 animate-spin" /> : <Truck className="w-4 h-4" />}
                    Atur Pengiriman
                  </Button>
                )}
                {activeOrder.tracking_number && (
                  <Button
                    onClick={() => handleTrackPackage(activeOrder.tracking_number!)}
                    disabled={isTracking}
                    variant="outline"
                    className="border-blue-200 text-blue-700 hover:bg-blue-50 gap-2 font-semibold"
                  >
                    {isTracking ? <Loader2 className="w-4 h-4 animate-spin" /> : <MapPin className="w-4 h-4" />}
                    Lacak Paket
                  </Button>
                )}
                {activeOrder.status?.toLowerCase() === 'shipped' && (
                  <Button
                    onClick={() => handleMarkDelivered(activeOrder.id)}
                    disabled={isMarkingDelivered}
                    variant="outline"
                    className="border-emerald-200 text-emerald-700 hover:bg-emerald-50 gap-2 font-semibold"
                  >
                    {isMarkingDelivered ? <Loader2 className="w-4 h-4 animate-spin" /> : <CheckCircle2 className="w-4 h-4" />}
                    Tandai Selesai
                  </Button>
                )}
                {isOrderCancellable(activeOrder.status) && (
                  <Button
                    onClick={() => handleCancelOrder(activeOrder.id)}
                    disabled={isCancelling}
                    variant="outline"
                    className="border-red-200 text-red-600 hover:bg-red-50 gap-2 font-semibold"
                  >
                    {isCancelling ? <Loader2 className="w-4 h-4 animate-spin" /> : <span className="text-sm">✕</span>}
                    {activeOrder.status?.toLowerCase() === 'cancel_requested' ? 'Setujui Pembatalan' : 'Batalkan Pesanan'}
                  </Button>
                )}
                </div>
              </div>

              {activeOrder.order_items && activeOrder.order_items.length > 0 && (
                <div className="border rounded-xl p-4 bg-white">
                  <h4 className="text-xs font-bold text-gray-400 uppercase tracking-wider mb-3">Item Produk</h4>
                  <div className="divide-y">
                    {activeOrder.order_items.map((item) => (
                      <div key={item.id} className="py-3 flex flex-col sm:flex-row sm:justify-between sm:items-center gap-2 text-sm">
                        <div className="flex items-center gap-3">
                          <div className="relative w-12 h-12 rounded-md bg-gray-100 border border-gray-200 flex items-center justify-center overflow-hidden shrink-0">
                            {item.produk_varian?.img ? (
                              <Image
                                src={item.produk_varian.img}
                                alt={item.product_name || 'Produk'}
                                fill
                                sizes="48px"
                                className="object-cover"
                              />
                            ) : (
                              <Package className="w-5 h-5 text-gray-400" />
                            )}
                          </div>
                          <div>
                            <p className="font-medium text-gray-800">{item.product_name || 'Produk'}</p>
                            {item.ukuran && <p className="text-xs text-gray-500">Varian: {item.ukuran}</p>}
                          </div>
                        </div>
                        <div className="text-right sm:text-right">
                          <p className="font-semibold text-gray-900">{item.qty} x Rp {item.price.toLocaleString('id-ID')}</p>
                        </div>
                      </div>
                    ))}
                  </div>
                </div>
              )}

              {trackingData && (
                <div className="border rounded-xl p-4 bg-white animate-in fade-in slide-in-from-top-2">
                  <h4 className="text-sm font-bold text-gray-800 mb-4 border-b pb-2">Riwayat Perjalanan Paket</h4>
                  <div className="space-y-4">
                    {trackingData.length === 0 ? (
                      <p className="text-sm text-gray-500 italic">Belum ada riwayat pergerakan paket.</p>
                    ) : (
                      trackingData.map((track, idx) => (
                        <div key={idx} className="flex gap-3">
                          <div className="flex flex-col items-center">
                            <div className={`w-2.5 h-2.5 rounded-full ${idx === 0 ? 'bg-blue-500' : 'bg-gray-300'}`} />
                            {idx !== trackingData.length - 1 && <div className="w-px h-full bg-gray-200 my-1" />}
                          </div>
                          <div className="pb-2">
                            <p className={`text-sm font-medium ${idx === 0 ? 'text-gray-900' : 'text-gray-600'}`}>
                              {track.note}
                            </p>
                            <p className="text-xs text-gray-400 flex items-center gap-1 mt-0.5">
                              <Clock className="w-3 h-3" />
                              {new Date(track.updated_at).toLocaleString('id-ID')}
                            </p>
                          </div>
                        </div>
                      ))
                    )}
                  </div>
                </div>
              )}

              <div>
                <h4 className="text-sm font-bold text-gray-900 mb-3 border-b pb-2">Ringkasan Pesanan</h4>
                <div className="space-y-2 mb-4">
                  <div className="flex justify-between text-sm text-gray-600">
                    <span>Subtotal Produk</span>
                    <span className="font-medium text-gray-900">
                      Rp {((activeOrder.grand_total || 0) - (activeOrder.shipping_cost || 0) + (activeOrder.discount || 0)).toLocaleString('id-ID')}
                    </span>
                  </div>
                  {(activeOrder.discount || 0) > 0 && (
                    <div className="flex justify-between text-sm text-green-600">
                      <span>Voucher Diskon</span>
                      <span className="font-medium text-green-600">
                        - Rp {activeOrder.discount!.toLocaleString('id-ID')}
                      </span>
                    </div>
                  )}
                  <div className="flex justify-between text-sm text-gray-600">
                    <span>Ongkos Kirim</span>
                    <span className="font-medium text-gray-900">
                      Rp {(activeOrder.shipping_cost || 0).toLocaleString('id-ID')}
                    </span>
                  </div>
                  <div className="flex justify-between text-base font-bold text-gray-900 pt-2 border-t mt-2">
                    <span>Total Bayar</span>
                    <span>Rp {(activeOrder.grand_total || 0).toLocaleString('id-ID')}</span>
                  </div>
                </div>
              </div>
            </div>

            <div className="p-4 border-t flex justify-end bg-gray-50 rounded-b-2xl">
              <Button variant="outline" onClick={closeModal} className="w-full sm:w-auto">
                Tutup Panel
              </Button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
