import DashboardClient from '@/app/dashboard/components/DashboardClient';
import { STORE_NAME } from '@/lib/store-defaults';

export const metadata = {
  title: `Dashboard | ${STORE_NAME}`,
  description: `Panel manajemen produk dan pesanan ${STORE_NAME}.`,
};

async function fetchDashboardStats() {
  try {
    return {
      success: true,
      totalRevenue: 0,
      totalOrders: 0,
      totalProducts: 0,
      chartData: { daily: [], weekly: [], monthly: [] },
      topProducts: [],
      activeRulesCount: 0,
      fpGrowthRules: [],
    };
  } catch {
    return {
      success: false,
      totalRevenue: 0,
      totalOrders: 0,
      totalProducts: 0,
      chartData: { daily: [], weekly: [], monthly: [] },
      topProducts: [],
      activeRulesCount: 0,
      fpGrowthRules: [],
    };
  }
}

export default async function DashboardPage() {
  const stats = await fetchDashboardStats();
  return (
    <main className="w-full bg-gray-50 min-h-screen">
      <DashboardClient
        initialStats={
          stats as unknown as Parameters<typeof DashboardClient>[0]['initialStats']
        }
      />
    </main>
  );
}
