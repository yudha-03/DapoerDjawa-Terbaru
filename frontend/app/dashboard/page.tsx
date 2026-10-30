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
      chartData: { today: [], last7: [], last30: [], thisMonth: [], thisYear: [], allTime: [] },
      periodStats: {
        today: { revenue: 0, orders: 0 }, last7: { revenue: 0, orders: 0 }, last30: { revenue: 0, orders: 0 },
        thisMonth: { revenue: 0, orders: 0 }, thisYear: { revenue: 0, orders: 0 }, allTime: { revenue: 0, orders: 0 },
      },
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
      chartData: { today: [], last7: [], last30: [], thisMonth: [], thisYear: [], allTime: [] },
      periodStats: {
        today: { revenue: 0, orders: 0 }, last7: { revenue: 0, orders: 0 }, last30: { revenue: 0, orders: 0 },
        thisMonth: { revenue: 0, orders: 0 }, thisYear: { revenue: 0, orders: 0 }, allTime: { revenue: 0, orders: 0 },
      },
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
