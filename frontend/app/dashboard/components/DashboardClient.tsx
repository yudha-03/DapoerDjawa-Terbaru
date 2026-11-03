'use client';

import { useState, useEffect } from 'react';
import { useRouter } from 'next/navigation';

import { supabase } from '@/lib/supabase';
import dynamic from 'next/dynamic';
import type { Role, Tab } from '@/types/dashboard';

const OverviewTab = dynamic(() => import('./tabs/OverviewTab'), { ssr: false, loading: () => <div className="animate-shimmer h-96 rounded-2xl bg-gray-100" /> });
const ProductsTab = dynamic(() => import('./tabs/ProductsTab'), { ssr: false, loading: () => <div className="animate-shimmer h-96 rounded-2xl bg-gray-100" /> });
const OrdersTab = dynamic(() => import('./tabs/OrdersTab'), { ssr: false, loading: () => <div className="animate-shimmer h-96 rounded-2xl bg-gray-100" /> });
const SettingsTab = dynamic(() => import('./tabs/SettingsTab'), { ssr: false, loading: () => <div className="animate-shimmer h-96 rounded-2xl bg-gray-100" /> });
const AuditTab = dynamic(() => import('./tabs/AuditTab'), { ssr: false, loading: () => <div className="animate-shimmer h-96 rounded-2xl bg-gray-100" /> });
import Sidebar from './Sidebar';

export interface DashboardStats {
  success: boolean;
  totalRevenue?: number;
  totalOrders?: number;
  totalProducts?: number;
  chartData?: {
    today?: { name: string; revenue: number; orders?: number }[];
    last7?: { name: string; revenue: number; orders?: number }[];
    last30?: { name: string; revenue: number; orders?: number }[];
    thisMonth?: { name: string; revenue: number; orders?: number }[];
    thisYear?: { name: string; revenue: number; orders?: number }[];
    allTime?: { name: string; revenue: number; orders?: number }[];
  };
  periodStats?: {
    today?: { revenue: number; orders: number };
    last7?: { revenue: number; orders: number };
    last30?: { revenue: number; orders: number };
    thisMonth?: { revenue: number; orders: number };
    thisYear?: { revenue: number; orders: number };
    allTime?: { revenue: number; orders: number };
  };
  topProducts?: { nama: string; terjual: number; harga: string; gambar?: string }[];
  activeRulesCount?: number;
  fpGrowthRules?: Array<{
    product_a: string;
    product_b: string;
    product_c?: string | null;
    support: number;
    confidence: number;
    lift?: number;
    image_a?: string;
    image_b?: string;
    image_c?: string | null;
  }>;
  error?: string;
}

interface DashboardClientProps {
  initialStats: DashboardStats;
}

export default function DashboardClient({ initialStats }: DashboardClientProps) {
  const router = useRouter();
  const [role, setRole] = useState<Role | null>(null);
  const [activeTab, setActiveTab] = useState<Tab>('orders');
  const [isLoading, setIsLoading] = useState(true);
  const [sidebarOpen, setSidebarOpen] = useState(false);

  useEffect(() => {
    let isMounted = true;
    const checkAccess = async () => {
      try {
        const { data: { session } } = await supabase.auth.getSession();
        if (!session?.user?.email) {
          if (isMounted) router.replace('/login');
          return;
        }
        const { data: profile, error: profileError } = await supabase
          .from('users')
          .select('role')
          .eq('id_user', session.user.id)
          .maybeSingle();
        if (profileError || !profile || (profile.role !== 'admin' && profile.role !== 'owner')) {
          if (isMounted) router.replace('/login');
          return;
        }
        if (!isMounted) return;
        const userRole = profile.role as Role;
        setRole(userRole);
        setActiveTab(userRole === 'owner' ? 'overview' : 'orders');
      } catch {
        if (isMounted) router.replace('/login');
      } finally {
        if (isMounted) setIsLoading(false);
      }
    };
    void checkAccess();
    return () => { isMounted = false; };
  }, [router]);

  const handleSetActiveTab = (tab: string) => {
    if (!role) return;
    const requested = tab as Tab;
    if (role === 'admin') {
      setActiveTab(requested === 'products' || requested === 'orders' ? requested : 'orders');
      return;
    }
    if (role === 'owner') {
      setActiveTab(['overview', 'products', 'orders', 'settings', 'audit'].includes(requested) ? requested : 'overview');
    }
  };

  if (isLoading || !role) {
    return (
      <div className="min-h-screen flex items-center justify-center">
        <div className="animate-shimmer text-gray-500 font-medium flex items-center gap-2">
          <div className="w-5 h-5 border-2 border-gray-500 border-t-transparent rounded-full animate-spin" />
          Memeriksa akses keamanan...
        </div>
      </div>
    );
  }

  return (
    <div className="container mx-auto max-w-7xl px-3 sm:px-4 md:px-6 pt-20 sm:pt-24 md:pt-32 pb-16 flex flex-col md:flex-row gap-4 md:gap-8">
      {/* Mobile hamburger */}
      <button
        onClick={() => setSidebarOpen(true)}
        className="md:hidden flex items-center gap-2 self-start px-3 py-2 rounded-lg border border-gray-200 bg-white shadow-sm text-sm font-medium text-gray-700 hover:bg-gray-50 transition-colors"
        aria-label="Buka menu"
      >
        <svg className="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" strokeWidth={2}>
          <path strokeLinecap="round" strokeLinejoin="round" d="M4 6h16M4 12h16M4 18h16" />
        </svg>
        Menu
      </button>

      <Sidebar
        role={role}
        activeTab={activeTab}
        setActiveTab={handleSetActiveTab}
        open={sidebarOpen}
        onClose={() => setSidebarOpen(false)}
      />
      <div className="flex-1 flex flex-col min-h-0 min-w-0 w-full">
        {activeTab === 'overview' && role === 'owner' && <OverviewTab initialStats={initialStats} />}
        {activeTab === 'products' && (role === 'owner' || role === 'admin') && <ProductsTab />}
        {activeTab === 'orders' && (role === 'owner' || role === 'admin') && <OrdersTab />}
        {activeTab === 'settings' && role === 'owner' && <SettingsTab />}
        {activeTab === 'audit' && role === 'owner' && <AuditTab />}
      </div>
    </div>
  );
}
