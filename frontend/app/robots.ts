import { MetadataRoute } from 'next';
import { STORE_DOMAIN } from '@/lib/store-defaults';

export default function robots(): MetadataRoute.Robots {
  const baseUrl = STORE_DOMAIN;
  return {
    rules: {
      userAgent: '*',
      allow: '/',
      disallow: ['/dashboard/', '/profile/', '/checkout/', '/cart/'],
    },
    sitemap: `${baseUrl}/sitemap.xml`,
  };
}
