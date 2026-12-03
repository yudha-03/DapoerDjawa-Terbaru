# DapoerDjawa Production QA Test Script
**Tanggal:** 2026-12-03  
**Tester:** Manual execution + Backend verification by ratman4080  
**Environment:** Production (dapoerdjawa.my.id + Render backend)

---

## Setup Credentials

```
Customer:
Email: wukwuk911@gmail.com
Password: mamatkeren123

Admin:
Email: rahmatkeren122@gmail.com
Password: mamatkeren123

Owner:
Email: ownerdapoerdjawa@gmail.com
Password: owner123
```

**Midtrans Simulator:** https://simulator.sandbox.midtrans.com/  
**Biteship Dashboard:** https://dashboard.biteship.com/ (rahmatrohmatdoni@gmail.com / @Mamatkeren1)

---

## Instructions

1. Buka browser dalam **Incognito/Private mode** untuk setiap role test
2. Untuk setiap test: check ✓ jika PASS, ✗ jika FAIL, ~ jika BLOCKED
3. Screenshot setiap FAIL dan catat di kolom Notes
4. Jalankan test sesuai urutan (dependencies antar test)

---

## Section 1: Homepage & SEO (Unauthenticated)

**URL:** https://www.dapoerdjawa.my.id/

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 1.1 | Homepage loads successfully | Page loads within 3s, no errors | | |
| 1.2 | Hero carousel visible & functional | At least 1 banner shows, can swipe/navigate | | |
| 1.3 | Navigation menu works | Toko, Tentang links clickable | | |
| 1.4 | Footer social links present | Instagram, TikTok, WhatsApp icons visible | | |
| 1.5 | Page title format correct | No emoji (🐴), format: "DapoerDjawa \| Toko..." | | |
| 1.6 | Scroll to #shop section | Product grid appears after scroll | | |
| 1.7 | Product cards render (12 products × 2 variants) | At least 20 product cards visible | | |
| 1.8 | Product images load | No broken images, all have alt text | | |
| 1.9 | Product prices visible | Rp format, 300gr & 500gr variants shown | | |
| 1.10 | Click product card | Navigates to product detail page | | |

---

## Section 2: Product Detail Page

**URL:** Click any product from homepage

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 2.1 | Product detail loads | Product name, image, description visible | | |
| 2.2 | Variant selector works | Can select 300gr or 500gr | | |
| 2.3 | Price updates on variant change | Price changes when switching variants | | |
| 2.4 | Quantity selector works | Can increase/decrease quantity | | |
| 2.5 | Stock indicator visible | Shows "Stok: X" or "Habis" | | |
| 2.6 | Add to cart button enabled | Button clickable when stock available | | |
| 2.7 | Add to cart button disabled when stock = 0 | Button disabled/grayed for out-of-stock | | |
| 2.8 | FP-Growth bundling recommendations visible | "Rekomendasi Bundling" section shows 2-3 products | | |
| 2.9 | Breadcrumb navigation | Shows: Home > Kue Kering > [Product Name] | | |
| 2.10 | Product slug in URL | URL format: /product/[slug] (not UUID) | | |

---

## Section 3: Customer - Cart & Checkout

**Login as:** wukwuk911@gmail.com / mamatkeren123

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 3.1 | Login successful | Redirects to homepage, shows "Profil" in nav | | |
| 3.2 | Add product to cart | Cart icon shows count (badge) | | |
| 3.3 | Navigate to /cart | Cart page loads with added items | | |
| 3.4 | Cart shows product details | Image, name, variant, price, quantity, subtotal | | |
| 3.5 | Update quantity in cart | Subtotal updates correctly | | |
| 3.6 | Remove item from cart | Item disappears, cart updates | | |
| 3.7 | Cart bundling recommendations | Shows "Beli Bersama" suggestions based on cart | | |
| 3.8 | Cart empty state | Shows "Keranjang kosong" when no items | | |
| 3.9 | Proceed to checkout button | Navigates to /checkout | | |
| 3.10 | Checkout form loads | Shows: shipping address, courier selection, promo | | |
| 3.11 | Fill shipping address | All fields: nama, telp, alamat, kota, kodepos | | |
| 3.12 | Courier selection appears | Shows courier options (JNE, JNT, etc.) with prices | | |
| 3.13 | Select courier | Shipping cost adds to total | | |
| 3.14 | Apply promo code (if any active) | Discount applies to total | | |
| 3.15 | Invalid promo code handling | Shows error message | | |
| 3.16 | Order summary correct | Subtotal + ongkir - diskon = total correct | | |
| 3.17 | Place order button | Navigates to payment page | | |

---

## Section 4: Payment Integration (Midtrans)

**Continue from checkout**

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 4.1 | Payment page loads | Shows Midtrans Snap UI | | |
| 4.2 | Payment methods visible | Card, bank transfer, e-wallet options | | |
| 4.3 | Select Credit Card payment | Card input form appears | | |
| 4.4 | Use test card: 4811 1111 1111 1114 | Card accepted | | |
| 4.5 | CVV: 123, Exp: any future date | Payment processes | | |
| 4.6 | Go to Midtrans simulator | https://simulator.sandbox.midtrans.com/ | | |
| 4.7 | Find order by Order ID | Order appears in simulator | | |
| 4.8 | Click "Pay" in simulator | Payment status changes to SUCCESS | | |
| 4.9 | Return to DapoerDjawa | Redirects to /order-success page | | |
| 4.10 | Order success page shows | Order ID, total, status "Menunggu Konfirmasi" | | |
| 4.11 | Navigate to /orders | Order appears in order list | | |
| 4.12 | Order status = "Dibayar" or "Terkonfirmasi" | Status updated after webhook | | |

---

## Section 5: Shipping Tracking (Biteship)

**Continue from paid order**

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 5.1 | Login to Biteship dashboard | https://dashboard.biteship.com/ | | |
| 5.2 | Enable Testing Mode | Toggle "Enable mode testing" ON | | |
| 5.3 | Navigate to Shipping > Orders | Order list loads | | |
| 5.4 | Find order by tracking number | Order appears (match with DapoerDjawa order) | | |
| 5.5 | Update status: Teralokasi | Status changes in Biteship | | |
| 5.6 | Check DapoerDjawa /orders | Status updates to "Teralokasi" | | |
| 5.7 | Update status: Dalam Penjemputan | Status updates | | |
| 5.8 | Update status: Berhasil Dijemput | Status updates | | |
| 5.9 | Update status: Dalam Pengiriman | Status updates | | |
| 5.10 | Update status: Dalam Pengantaran | Status updates | | |
| 5.11 | Update status: Berhasil Dikirim | Status = "Selesai" | | |
| 5.12 | Tracking timeline visible in /orders | Shows full shipping history | | |

---

## Section 6: Customer - Profile & Orders

**Still logged in as customer**

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 6.1 | Navigate to /profile | Profile page loads | | |
| 6.2 | Profile shows user email | Displays wukwuk911@gmail.com | | |
| 6.3 | Edit profile name | Can update display name | | |
| 6.4 | Save profile changes | Changes persist after reload | | |
| 6.5 | Navigate to /orders | Order history page loads | | |
| 6.6 | Order list shows past orders | At least 1 order visible | | |
| 6.7 | Click order detail | Shows full order breakdown | | |
| 6.8 | Order items list correct | Matches original cart items | | |
| 6.9 | Order total matches | Subtotal + ongkir - diskon correct | | |
| 6.10 | Download invoice (if exists) | PDF downloads successfully | | |
| 6.11 | Logout | Returns to homepage, cart cleared | | |

---

## Section 7: Admin - Orders Management

**Login as:** rahmatkeren122@gmail.com / mamatkeren123

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 7.1 | Login successful | Redirects to /dashboard or admin panel | | |
| 7.2 | Dashboard shows admin menu | "Pesanan", "Produk" tabs visible | | |
| 7.3 | Navigate to Orders tab | Order list loads | | |
| 7.4 | Order list shows all orders | Multiple orders visible (all users) | | |
| 7.5 | Order filters work | Can filter by status (Pending, Paid, etc.) | | |
| 7.6 | Search order by ID | Search input filters correctly | | |
| 7.7 | Click order to view detail | Detail modal/page opens | | |
| 7.8 | Update order status dropdown | Shows: Konfirmasi, Proses, Kirim, Selesai, Batal | | |
| 7.9 | Change status to "Dikonfirmasi" | Status updates, shows in list | | |
| 7.10 | Cancel order option | Shows "Batalkan Pesanan" button | | |
| 7.11 | Cancel order with reason | Order status = "Dibatalkan" | | |
| 7.12 | Stock restored after cancel | Product stock increases | | |

---

## Section 8: Admin - Product Management

**Still logged in as admin**

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 8.1 | Navigate to Products tab | Product list loads (24 variants) | | |
| 8.2 | Product list shows: image, name, variant, stock, price | All columns visible | | |
| 8.3 | Search product by name | Search filters correctly | | |
| 8.4 | Edit product button | Opens edit modal/form | | |
| 8.5 | Edit product: change stock | Can update stock value | | |
| 8.6 | Edit product: change price | Can update price | | |
| 8.7 | Save changes | Product updates in list | | |
| 8.8 | Edit product: upload new image | Image upload works | | |
| 8.9 | Delete product (if allowed) | Product removed or soft-deleted | | |
| 8.10 | Create new product | "Tambah Produk" button exists | | |
| 8.11 | Create form: fill all fields | Name, desc, image, variants, stock, price | | |
| 8.12 | Submit new product | Product appears in list | | |

---

## Section 9: Owner - Analytics Dashboard

**Login as:** ownerdapoerdjawa@gmail.com / owner123

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 9.1 | Login successful | Redirects to /dashboard | | |
| 9.2 | Dashboard shows owner-only features | Analytics, FP-Growth, Settings tabs | | |
| 9.3 | Total revenue card visible | Shows Rp amount | | |
| 9.4 | Total orders card visible | Shows count | | |
| 9.5 | Total products card visible | Shows count (should be 24) | | |
| 9.6 | Period selector works | Can switch: Today, Last 7d, Last 30d, This Month, This Year, All Time | | |
| 9.7 | Revenue chart renders | Recharts graph shows data | | |
| 9.8 | Orders chart renders | Shows order count over time | | |
| 9.9 | Top products table | Shows best-selling products with images | | |
| 9.10 | Chart data updates on period change | Graph refreshes when switching periods | | |

---

## Section 10: Owner - FP-Growth Visualization

**Still logged in as owner**

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 10.1 | Navigate to FP-Growth tab | FP-Growth section loads | | |
| 10.2 | Active rules count visible | Shows number like "10 aturan aktif" | | |
| 10.3 | FP-Growth rules table | Shows: Product A, Product B, Product C (nullable), Support, Confidence, Lift | | |
| 10.4 | Rules sorted by confidence | Highest confidence first | | |
| 10.5 | Product images in rules | Thumbnail images for each product | | |
| 10.6 | Support values as percentage | Format: "5.2%" | | |
| 10.7 | Confidence values as percentage | Format: "65.3%" | | |
| 10.8 | Lift values as ratio | Format: "2.1x" or "2.1" | | |
| 10.9 | 2-itemset rules visible | Product A + Product B (C is null) | | |
| 10.10 | 3-itemset rules visible | Product A + Product B + Product C | | |
| 10.11 | Regenerate FP-Growth button | Button exists for manual trigger | | |
| 10.12 | Click regenerate (optional) | Shows loading, rules update | | |

---

## Section 11: Owner - Settings & User Management

**Still logged in as owner**

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 11.1 | Navigate to Settings tab | Settings panel loads | | |
| 11.2 | Promo code management visible | List of promo codes | | |
| 11.3 | Create promo code | Form: code, discount, expiry, max usage | | |
| 11.4 | Save promo code | Code appears in list | | |
| 11.5 | Edit promo code | Can modify existing promo | | |
| 11.6 | Delete promo code | Code removed from list | | |
| 11.7 | Banner management visible | List of homepage banners | | |
| 11.8 | Upload banner image | Image upload works | | |
| 11.9 | Set banner order | Can reorder banners (drag or input) | | |
| 11.10 | Delete banner | Banner removed | | |
| 11.11 | User management section | Shows all users with roles | | |
| 11.12 | Invite admin form | Email input + "Invite" button | | |
| 11.13 | Send admin invite | Email sent (check if notification appears) | | |
| 11.14 | Change user role | Dropdown: Customer, Admin, Owner | | |
| 11.15 | Audit log visible | Shows admin/owner activity history | | |
| 11.16 | Audit log entries correct | Actions: login, product edit, order update, etc. | | |

---

## Section 12: SEO & Technical

**Use browser dev tools and validators**

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 12.1 | Check /robots.txt | https://www.dapoerdjawa.my.id/robots.txt exists | | |
| 12.2 | Check /sitemap.xml | https://www.dapoerdjawa.my.id/sitemap.xml exists | | |
| 12.3 | Check /llms.txt (optional) | https://www.dapoerdjawa.my.id/llms.txt exists | | |
| 12.4 | View page source: JSON-LD schema | Search for `<script type="application/ld+json">` | | |
| 12.5 | JSON-LD contains Product schema | Has @type: Product on product pages | | |
| 12.6 | JSON-LD contains Organization schema | Has @type: Organization on homepage | | |
| 12.7 | OG meta tags present | og:title, og:description, og:image in `<head>` | | |
| 12.8 | Twitter card meta tags | twitter:card, twitter:title, etc. | | |
| 12.9 | Canonical URL set | `<link rel="canonical">` present | | |
| 12.10 | 404 page works | Navigate to /nonexistent-page, returns 404 page | | |
| 12.11 | HTTPS redirect | Try http://dapoerdjawa.my.id, should redirect to https | | |
| 12.12 | Console errors check | Open DevTools Console, no red errors on key pages | | |

---

## Section 13: Responsive & Accessibility (Optional)

**Use browser responsive mode**

| # | Test Case | Expected Result | Status | Notes |
|---|-----------|-----------------|--------|-------|
| 13.1 | Mobile view (375px) | Layout responsive, no horizontal scroll | | |
| 13.2 | Tablet view (768px) | Layout adapts correctly | | |
| 13.3 | Navigation menu mobile | Hamburger menu works | | |
| 13.4 | Product grid mobile | Cards stack vertically | | |
| 13.5 | Checkout form mobile | All fields accessible | | |
| 13.6 | Images have alt attributes | Right-click images, check alt text | | |
| 13.7 | Buttons have aria-labels (icon buttons) | Inspect icon-only buttons | | |
| 13.8 | Form labels associated with inputs | Click label, input focuses | | |
| 13.9 | Keyboard navigation | Tab through forms, can submit with Enter | | |
| 13.10 | Focus visible on interactive elements | Focus ring/outline visible | | |

---

## Summary Table

**To be filled after testing:**

| Section | Total | Pass | Fail | Blocked |
|---------|-------|------|------|---------|
| 1. Homepage & SEO | 10 | | | |
| 2. Product Detail | 10 | | | |
| 3. Customer - Cart & Checkout | 17 | | | |
| 4. Payment Integration | 12 | | | |
| 5. Shipping Tracking | 12 | | | |
| 6. Customer - Profile | 11 | | | |
| 7. Admin - Orders | 12 | | | |
| 8. Admin - Products | 12 | | | |
| 9. Owner - Analytics | 10 | | | |
| 10. Owner - FP-Growth | 12 | | | |
| 11. Owner - Settings | 16 | | | |
| 12. SEO & Technical | 12 | | | |
| 13. Responsive (Optional) | 10 | | | |
| **TOTAL** | **146** | | | |

**Pass Rate:** ____%

---

## Notes & Bugs Found

_(Add detailed descriptions, screenshots, and reproduction steps here)_

---

**Completed by:** _________________  
**Date:** _________________  
**Signature:** _________________
