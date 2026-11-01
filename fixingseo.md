# fixingseo.md - Master SEO, AIO, AEO and GEO Strategy and Execution Prompt (November 2026)

Version 4. Supersedes v1 (technical-only), v2 (market and keyword strategy) and v3 (AI surfaces).

v1 fixed what was broken. v2 decided what to win. v3 extended the target surface from the ten blue
links to the AI answers that now sit above them. v4 adds Part II: twenty appendices of working
material - the enumerated keyword map, query fan-out maps, per-page briefs, ready-to-paste file
implementations, the AI prompt library, measurement sheets, a ninety-day schedule, the GBP field
sheet, review and outreach templates, a verification cookbook, acceptance checklists, a risk
register with a rollback plan, a penalty runbook, an owner onboarding sheet in Indonesian, and a
decision log.

Read the whole file before your first tool call. Then work the sequenced roadmap in section 12.
Do not skip a gate. Do not report a result you did not produce.

---

## 0. Mission

Move `dapoerdjawa.my.id` from "a website that exists" to "the property Balikpapan searches land on
when they want kue kering", and make it citable in AI answer engines, without regressing a single
existing feature and without violating the project constraints in section 1.

"Overkill" here means depth, coverage and measurement: every crawlable surface correct, every
structured-data type the real data supports, every claim proven with real tool output, a keyword map
tied to real harvested queries, a repeatable script that fails the build when SEO regresses, and an
explicit plan for the surfaces only the owner can touch.

Maximum aggression inside the rules. Section 15.1 explains why the rules matter more here than they
would for a disposable affiliate site.

---

## 1. Non-negotiables

These come from the project's own operating rules. Violating one is a failed task.

1. **Language.** All user-facing copy in Indonesian, formal-student register. Avoid "kalau" (use
   "apabila"), avoid "feeling" (use "intuisi"), avoid "di mana-mana" (use "di berbagai tempat").
2. **No em dash, no en dash** in any string that could reach the site or a document. Plain hyphen
   only. Applies to meta descriptions, JSON-LD, FAQ answers, alt text and titles.
3. **No semicolons inside table cells** in any document you produce.
4. **The store owner is a woman.** "Ibu", never "Ibu/Bapak".
5. **Role naming.** "Customer" in documentation equals `user` in the database. Deliberate. Do not
   "fix" it.
6. **FP-Growth lives only in the backend** (`backend/src/modules/analytics/fp-growth.engine.ts`,
   `analytics.service.ts`). The frontend only displays results. No dual layer, no fallback
   algorithm, no client-side mining. Never introduce one.
7. **Do not break the thesis surface.** This system is the object of an academic thesis. The owner
   dashboard, the 8-step FP-Growth visualisation, the bundling cards and the PDF export are
   evidence. SEO work must not alter their behaviour, their data contracts, or the API response
   shapes they consume.
8. **Next.js version warning.** `frontend/AGENTS.md` states this Next.js release has breaking
   changes versus your training data, and instructs you to read `node_modules/next/dist/docs/`
   before writing code. Do that. Do not assume App Router behaviour from memory.
9. **Midtrans and Biteship are sandbox.** Do not touch payment or shipping logic.
10. **No SEO dependencies.** `next` already ships the Metadata API, `sitemap.ts`, `robots.ts`,
    `manifest.ts`, `opengraph-image.tsx` via `next/og` and `ImageResponse`. Use them. The only
    permitted addition is `@next/bundle-analyzer` as a devDependency.

---

## 2. Site facts

```
Public domain      https://www.dapoerdjawa.my.id  (canonical host, www, https)
Apex                https://dapoerdjawa.my.id  -> 308 -> www
Repo root           C:\Users\blu\Desktop\DapoerDjawa
Frontend root       frontend/
Backend root        backend/   (NestJS 11, out of scope except where noted)
Hosting             Cloudflare edge -> Vercel (Next.js) -> Render backend
Framework           Next.js 16.3.6, App Router, React 19.2.4, TypeScript, Tailwind CSS 4
Rendering           ISR on / and /product/[id] (revalidate = 300). Rest static.
Business            DapoerDjawa. Home bakery. Kue kering. Perum BDS 2, Balikpapan,
                    Kalimantan Timur. Operating since 2020.
Catalogue           12 products, 24 variants (300gr, 500gr), Rp45.000 to Rp120.000
Audience            Indonesian-language local searchers, Balikpapan first
Social              instagram.com/_dapoer_djawa, tiktok.com/@dapoer_djawa, WhatsApp
```

`frontend/lib/store-defaults.ts` exports `STORE_NAME`, `STORE_TAGLINE`, `STORE_DESCRIPTION`,
`STORE_DOMAIN`. Every new string derives from these. Never hardcode brand or domain.

---

## 3. Market reality - measured, not assumed

Recon performed November 2026. This is the section that separates a plan from a checklist. Read it
before deciding what to build.

### 3.1 Who actually occupies the SERPs

Google's live results page is bot-walled from an automated environment, so this comes from a
search-index query pass plus a 99-query harvest from Google's own autocomplete endpoint
(`suggestqueries.google.com`, `hl=id`, `gl=id`). Treat the player list as accurate and the precise
ordering as approximate. Confirm both in Search Console once section 7.4 is live.

```
QUERY: kue kering balikpapan
  siyankes.balikpapan.go.id            city government health directory (junk match)
  instagram.com/kikitchen.bpn
  instagram.com/kanas_kitchen          "Kue Premium Balikpapan"
  instagram.com/popular/una-bakery-balikpapan
  sofiasnack.com                       snack factory, real e-commerce
  kumparan.com                         news listicle
  gofood.co.id                         delivery platform
  VERDICT: no strong dedicated local bakery WEBSITE holds this. Instagram profiles and
           aggregators win by default. ENTERABLE.

QUERY: toko kue kering balikpapan
  wanderlog.com/place/details/...      POI pages
  wanderlog.com/list/geoCategory/...   "The 45 best cake shops and cake bakeries in
                                       Balikpapan", "The 34 best bakeries in Balikpapan",
                                       "The 31 best cake shops ... East Kalimantan"
  cards.keenable.ai                    auto-generated POI cards
  instagram.com
  tokopedia.com
  VERDICT: an AI-generated travel aggregator owns this SERP. Not a bakery.

QUERY: hampers balikpapan and hampers lebaran balikpapan
  floweradvisor.co.id/collections/eid-al-fitr/balikpapan
  floweradvisor.co.id/collections/balikpapan-hampers
  delovery.com/occasion/lebaran/balikpapan
  pusatparcel.com/occasion/lebaran/balikpapan
  pinus.florist/hampers-balikpapan/
  pluto.florist
  giftbasketsoverseas.com/indonesia/Balikpapan
  gofood.co.id (The Harvest Cakes)
  VERDICT: national florist and parcel chains own this with templated city pages and strong
           domain authority. Head-on loss for a new domain.

QUERY: oleh oleh balikpapan
  indonesia.travel, balikpapantv.jawapos.com, en.wikipedia.org, balikpapan.go.id,
  jdih.balikpapan.go.id
  Intent is amplang, mantau, kepiting, sepinggan - the recognised Balikpapan souvenirs.
  Kue kering is not the local souvenir.
  VERDICT: WRONG INTENT. Do not build a primary page for this phrase.

QUERY: custom cake balikpapan
  wanderlog.com, gofood.co.id, cards.keenable.ai, and named local cake shops
  (Lindalinn, Mahony Cakes, The Harvest Cakes, Livii Cake, Ester Cake, Kookirookie)
  NOTE: DapoerDjawa sells kue kering, not custom cakes. See 3.4.
```

### 3.2 The single most useful finding

Wanderlog holds multiple top positions for "toko kue kering balikpapan" and "custom cake
balikpapan" with pages titled "The 45 best cake shops and cake bakeries in Balikpapan". Those pages
are built from Google Maps point-of-interest data. It is an aggregator standing on top of Google
Business Profile.

**Consequence: getting DapoerDjawa properly onto Google Maps is the mechanism by which the business
appears for free inside the listicles that currently own the SERP.**

The owner-side Google Business Profile work in section 7 is therefore not a side quest. It is the
highest-leverage item in this entire document, ahead of every line of code.

### 3.3 Competitive structure, summarised

```
OPPONENT TYPE                EXAMPLE                        BEAT THEM WITH
Government, news, travel     go.id, kumparan, travel sites  A real commercial page with
                                                            prices, photos, ordering

AI POI aggregators           wanderlog.com, keenable.ai     GBP completeness, a real
                             (built from Google Maps)       business site, real reviews

Social profiles              Instagram, TikTok, Threads     On-site pages that own the
                                                            commercial intent

National hampers chains      floweradvisor, delovery,       Product-specific and
                             pusatparcel, pinus.florist     local-specific angles they
                             (templated /city pages)        cannot authentically fill

Delivery platforms           gofood.co.id, Tokopedia        Co-exist. Discovery surfaces,
                                                            not enemies

Local bakery websites        almost none                    Everything. This is the gap.
```

### 3.4 Product truth check - do this before building anything

The original keyword brief listed "custom cake" and "cake delivery Balikpapan". The catalogue is 12
kue kering products: Nastar Classic, Putri Salju, Cookies Cokelat, Kastengel Keju, Cookies Cokelat
and Vanila, Nastar Daun, Nastar Keranjang, Kue Kacang, Sagu Keju, Lidah Kucing, Semprit Bunga,
Semprit Panjang.

**Confirm with the owner, before building anything, whether custom cakes or cake delivery are
offered at all.** If they are not, building those pages creates a mismatch between query intent and
destination. Better to be absent from a query than to rank for it and waste the visitor. This is a
five-minute question that prevents weeks of wasted work.

---

## 4. What is broken right now - measured

Baseline captured November 2026. Re-verify each before changing it, and record the before value.

### 4.1 Confirmed working - do not break

```
robots.txt            200, text/plain, correct content, correct Sitemap: line
sitemap.xml           200, application/xml, 18 URLs (6 static + 12 product)
/                     200, x-nextjs-prerender: 1. Head complete: title, description,
                      keywords, robots, canonical, og:*, twitter:*
/nonexistent-path     404, real status code, styled page, no soft-404
Canonicals            present on 15 routes including every indexable page
noindex               correct on /dashboard, /cart, /checkout, /orders, /order-success,
                      /profile, /login, /register, /forgot-password, /update-password,
                      /auth/*
JSON-LD               Bakery (home), Product + AggregateOffer + Brand (product),
                      BreadcrumbList (product, cart, orders)
JSON-LD escaping      all three do .replace(/</g, '\u003c'). Keep this pattern.
Trailing slash        /cart/ -> 308 -> /cart, consistent
Security headers      CSP, HSTS 2yr preload, X-Frame-Options DENY, nosniff,
                      referrer-policy, permissions-policy
```

### 4.2 Broken - P0

```
B1  /og-image.png -> 404. Declared in frontend/app/layout.tsx as openGraph.images[0] and
    twitter.images[0], and referenced again in frontend/app/page.tsx. Every share card
    sitewide is blank.
B2  /placeholder.png -> 404. Used as the image fallback in
    frontend/app/(shop)/product/[id]/page.tsx (twice) and frontend/app/page.tsx.
    A different and also-missing asset is used server side:
    backend/src/modules/orders/orders.service.ts -> '/placeholder.jpg'.
    Extension mismatch. Both 404.
B3  Zero analytics. No gtag, no googletagmanager, no G- id, no Plausible, no Umami, no
    Clarity anywhere in frontend/. No measurement of any kind exists.
B4  No Search Console verification artefact. No google-site-verification meta, no HTML file
    in frontend/public/. Sitemap submission status unknown.
B5  Product URLs are bare UUIDs, e.g. /product/bf81a506-1894-4bfe-87bd-ba947059cbe3.
    No keyword in the path, no slug route, no readable redirect.
```

### 4.3 Unverified - test these first, they change the plan

```
U1  Product page <head>. frontend/app/(shop)/product/[id]/page.tsx defines a correct
    generateMetadata (~line 12). But a live fetch of a product URL returned a <head>
    containing only charSet, viewport, font preloads, stylesheets, script tags and
    meta next-size-adjust. No title, no description, no canonical, no og:*, no robots meta.
    Body content IS present in the HTML, so this is head-only and may be a streaming
    artefact Google resolves after render.
    TEST: fetch a product URL, save raw HTML, inspect. Then run the same URL through
    Search Console URL Inspection for what Googlebot received. Paste both.
U2  Title template double-application. frontend/app/layout.tsx sets
    title: { default: STORE_NAME, template: '%s | DapoerDjawa' }.
    frontend/app/page.tsx sets title: `${STORE_NAME} | ${STORE_TAGLINE}` and the live title
    is "DapoerDjawa | Toko Kue Kering Premium Balikpapan" - not doubled.
    frontend/app/(shop)/product/[id]/page.tsx sets title: `${nama_produk} | ${STORE_NAME}`.
    If the root template applies to child segments, that renders
    "Nastar Classic | DapoerDjawa | DapoerDjawa".
    TEST: curl a product URL and grep the title. If doubled, strip the manual suffix.
U3  Core Web Vitals. Not measurable until 11.1 lands. Then run PageSpeed Insights on / and a
    product URL. Record LCP, INP, CLS and the LCP element.
U4  JS payload. The homepage head ships 14 script chunks. Measure gzipped first-load JS for
    / and /product/[id] before and after.
```

### 4.4 Structural gaps

```
G1   No generateStaticParams on /product/[id]. First request per product is a cold render.
G2   No slug column, no slug route.
G3   No image sitemap entries, no sitemap index.
G4   Static sitemap entries all use lastModified: new Date(), i.e. the build timestamp, so
     Google learns to ignore lastmod sitewide.
G5   Product meta description is a blind 150-char slice of the blurb, truncating mid-word.
G6   og:type is 'article' on product pages.
G7   Product og:image declared 1200x630 while the asset is a square product photo.
G8   Hero LCP image resolves to w=3840 with no fetchPriority="high" on the element. Slides
     2-5 correctly use loading="lazy"; slide 1 has no loading attribute.
G9   Header nav contains exactly two links (/#shop, /#about). Footer carries the 5 legal routes.
G10  No FAQPage structured data on /faq despite real FAQ content.
G11  No Review or AggregateRating anywhere, although the product page already fetches the
     reviews table and passes initialReviews to DetailClient.
G12  LocalBusiness (Bakery) is emitted from components/home/MainPageClient.tsx, so it exists
     only on the homepage. No Organization node. Missing geo, openingHoursSpecification,
     sameAs (the Instagram, TikTok and WhatsApp URLs are already in
     components/layout/Footer.tsx), areaServed.
G13  BreadcrumbList ships only where <Breadcrumbs> renders: product, cart, orders. Cart and
     orders are noindex, so effectively product-only.
G14  No funnel events (view_item, add_to_cart, begin_checkout, purchase).
G15  No content beyond the catalogue and five legal pages. No service pages, no occasion
     pages, no FAQ hub, no informational layer. This is the ceiling.
G16  No off-page presence plan. No citations, no directory listings, no entity corroboration.
```

### 4.5 Two absences worth naming

The CSP in `frontend/next.config.ts` already allow-lists `static.cloudflareinsights.com` and
`cloudflareinsights.com`, so Cloudflare Web Analytics was intended and never wired. Use it.

`frontend/vercel.json` exists only to add `Access-Control-Allow-Origin:
https://www.dapoerdjawa.my.id`. Leave it alone.

---

## 5. Keyword strategy

Derived from 99 real autocomplete suggestions plus the SERP recon in section 3. This replaces the
blank keyword line in the original brief. Classify every row, then build only what the
classification says to build.

### 5.1 Own these first - local commercial intent, weak competition

```
QUERY                                          WHY IT IS WINNABLE
kue kering balikpapan                           No strong bakery website holds it
toko kue kering balikpapan                      Aggregators and Instagram only
harga kue kering balikpapan                     Nobody publishes local prices. You have 24 SKUs
kue kering enak di balikpapan                   Editorial gap
kue kering khas balikpapan                      Provenance gap
hampers kue kering balikpapan                   Product-specific. National players cannot fill it
jual hampers balikpapan                         Commercial gap
toko hampers balikpapan                         Commercial gap
hampers murah balikpapan                        Price-led gap
hampers premium balikpapan                      Price-led gap
kue nastar terdekat                             Product plus local intent, almost no competition
kue putri salju terdekat                        Same
kue lidah kucing terdekat                       Same
kue kering tahan berapa lama                    Informational, zero local competition
```

### 5.2 Build for these - occasion and use-case clusters

```
hampers lebaran balikpapan         hampers natal balikpapan        hampers imlek balikpapan
hampers lebaran 2026 balikpapan    kue kering lebaran              kue lebaran kering
kue kering kaleng                  kue kering kaleng lebaran       kue kering kaleng murah
harga kue kering kaleng            kue kering untuk hajatan        kue kering untuk hajatan pernikahan
kue kering untuk hajatan yang tahan lama
kue kering untuk hantaran lamaran  kue kering untuk snack box
kue kering untuk isian snack box   kue kering untuk suguhan tamu
kue kering untuk pengajian         kue kering snack box
aneka kue kering untuk hajatan     contoh kue kering untuk hajatan
ide kue kering untuk hajatan       rekomendasi kue kering untuk hajatan
kue kering hajatan modern          beli kue kering kiloan          jual kue kering kiloan terdekat
kue kering tahan lama untuk dijual agar kue kering tahan lama       kue kering renyah tahan lama
```

The hajatan and snack box cluster is the highest-value under-served opportunity in the whole
harvest. High commercial intent, real product fit, and nobody in Balikpapan is publishing for it.
Several of these are wedding and catering buyers, not retail gift buyers, which means larger orders.

### 5.3 Informational cluster - the AI citation surface

```
kue kering tahan berapa lama
kue kering tahan berapa lama di kulkas
kue kering tahan berapa lama di suhu ruang
kue kering tahan berapa lama di toples
kue kering tahan berapa lama tanpa pengawet
kue nastar tahan berapa lama
kue putri salju bertahan berapa lama    kue putri salju tahan berapa lama
kue lidah kucing tahan berapa lama      kue sagu keju kalori
kue sagu keju kemasan                   kue sagu keju toples
kue nastar berasal dari mana            kue nastar nanas lembut dan renyah tahan lama
kue kering khas kalimantan timur
kue kering khas sulawesi                kue kering bugis        kue kering sagu gula merah
kue kering dari tepung ararut           kue kering kelapa       kue kering kacang
```

Two reasons this cluster matters. First, real search demand with zero local competition. Second,
and more importantly, it is exactly the shape AI answer engines quote: a question-shaped heading
followed by a self-contained factual passage.

**You already hold a quotable fact.** The product copy states Nastar Classic keeps "3-4 minggu di
suhu ruang, lebih lama bila disimpan di kulkas". That is a specific, verifiable, citable number from
a real producer. Lead with it. Facts like that are what get lifted into AI answers and they cost
nothing to publish.

The regional rows are also a defensible identity play. Sagu Keju and Kue Kacang are genuinely
regional products. A provenance page about East Kalimantan kue kering traditions, with your own
products inside it, is legitimate, distinctive and hard for a national chain to copy. **Do not
fabricate heritage you cannot support. Get the real story from the owner first.**

### 5.4 District intent - handle with extreme care

```
toko kue balikpapan selatan / timur / utara / barat / tengah
toko kue balikpapan terdekat / baru / regency / permai / 24 jam
```

Google names exactly this pattern as doorway abuse: "multiple domain names or pages targeted at
specific regions or cities that funnel users to one page."

**Do not build one templated page per district.** If you build local pages at all, they must be
delivery-coverage pages carrying real, distinct, checkable information: which districts are served,
typical delivery windows, delivery cost behaviour, and any real difference in service. Three pages
with genuine substance beat five templated ones, and the templated version can cost the entire
domain. When in doubt, fold district information into one well-structured delivery page instead of
splitting it.

### 5.5 Do not chase these

```
oleh oleh balikpapan, oleh oleh balikpapan apa saja, oleh oleh balikpapan dekat bandara,
oleh oleh balikpapan kepiting / mantau / sepinggan
   Wrong product. Intent is amplang, mantau, kepiting. Government and travel sites win.

custom cake balikpapan
   Hold until the owner confirms whether custom cakes are offered. See 3.4.

kue kering murah bandung / surabaya / malang / jogja / makassar / jakarta
   Out of market. Serving these cities as landing pages is doorway abuse.

hampers buah balikpapan, tas hampers balikpapan
   You do not sell fruit hampers or hamper containers. Product mismatch.

kue kering monde kaleng, kue kering nissin kaleng, nastar holland bakery,
kastengel holland bakery, kue lidah kucing holland bakery, kue lidah kucing di indomaret,
kue sagu keju di alfamart
   Competitor and retail brands. Cannot win, should not try.

mimpi beli kue kering
   Dream interpretation intent. Not commercial. Ignore.
```

### 5.6 Keyword to URL map - mandatory deliverable

Every row: query, intent class, target URL, page title, existing or new. Mark anything you are
inferring rather than measuring as inferred. Once Search Console is live, replace the inferred rows
with real impression and position data.

---

## 6. Track A - Technical execution

### Track A0. Ground truth
Resolve U1 to U4. Nothing else starts until U1 is answered, because the product-page fix depends on
it.

**Gate:** a written answer to each of U1 to U4 with the raw command output that supports it.

### Track A1. Crawl and index integrity

**A1.1 Open Graph image (B1).** Create `frontend/app/opengraph-image.tsx` with `ImageResponse` from
`next/og`. 1200x630. Brand colours from the codebase: `#d97706`, `#111111`, `#fffbeb`. Content:
wordmark, `STORE_TAGLINE`, and a catalogue line. Export `alt`, `size`, `contentType`. Add a
per-product `frontend/app/(shop)/product/[id]/opengraph-image.tsx` rendering the product name, its
minimum price via `Intl.NumberFormat('id-ID')`, and the product photo. Remove the `/og-image.png`
references from `frontend/app/layout.tsx` and `frontend/app/page.tsx`.

**Gate:** `curl -sSI .../opengraph-image | grep -i content-type` returns `image/png`, the same for a
product URL, and `grep -rn "og-image.png" frontend/app frontend/components` returns nothing.

**A1.2 Image fallback (B2).** Create a real `frontend/public/placeholder.png`, or repoint every
fallback at an existing asset. Sync the backend string in
`backend/src/modules/orders/orders.service.ts` so png and jpg no longer disagree.

**Gate:** `/placeholder.png` returns 200. Then extract every `src` and `srcset` URL from the
rendered homepage and one product page, HEAD-check each, and report the full list with statuses. No
rendered image may 404.

**A1.3 Honest sitemap (G3, G4).** Rewrite `frontend/app/sitemap.ts`:
- Real `lastModified` per URL. Static pages use a date you set per page and update only when that
  page's content changes. Products use their own.
- Drop `priority` and `changeFrequency`. Google ignores both.
- Add `images` entries per product URL, sourced from `produk_varian.img`.
- Add every new URL from Track B as it ships.
- Keep the `STORE_DOMAIN` import. Never hardcode.
- If the count passes roughly 200, split into a sitemap index.

**Gate:** `curl -sS .../sitemap.xml` parses as XML, every `<loc>` returns 200, no noindex URL is
present, `lastmod` values differ where change times differ, image entries exist.

**A1.4 robots.txt.** Keep the five existing disallows and add `/orders/`, `/login`, `/register`,
`/forgot-password`, `/update-password`, `/invite`, `/auth/`, `/order-success`. **Keep `/cart` and
`/checkout` crawlable-but-noindexed.** They carry `robots: { index: false }`, which only works if
Google is allowed to fetch them. Moving them to Disallow would hide the noindex and is a regression.
Add explicit allows for `OAI-SearchBot`, `PerplexityBot`, `Google-Extended`, `GPTBot`. Then verify
at the Cloudflare layer that bot protection is not blocking them anyway. That is a dashboard check.
State it as one.

**A1.5 IndexNow.** Add `frontend/app/api/indexnow/route.ts` posting changed URLs to
`https://api.indexnow.org/indexnow`, with a key file at `frontend/public/<key>.txt`. Trigger from
the admin paths that mutate products, promos and banners. Bing, Yandex, Naver and the Copilot
discovery path receive it. Do not attempt Google sitemap ping. It is deprecated.

**A1.6 Host hygiene.** Collapse `http://` straight to `https://www.` so the chain is one hop.
Redirect `dapoerdjawa.vercel.app` and any preview alias to the canonical host. Set
`poweredByHeader: false`.

**Gate:**
```
curl -sS -o /dev/null -L -w "%{url_effective} %{http_code} hops=%{num_redirects}\n" \
  http://dapoerdjawa.my.id/     -> expect https://www.dapoerdjawa.my.id/ 200 hops=1
curl -sSI https://dapoerdjawa.vercel.app/ | grep -i location
curl -sSI https://www.dapoerdjawa.my.id/ | grep -i x-powered-by    -> absent
```

### Track A2. Readable product URLs (B5, G2)

Bare UUIDs waste the strongest on-page signal available and read as untrustworthy in a SERP. This is
the highest-value technical fix in the plan.

1. Add a `slug` column to `produk`. New migration in `backend/sql/`, matching the numbering and
   comment style of the existing files. Name it `11-add-slug-to-produk.sql`. Backfill from
   `nama_produk`: lowercase, strip accents, spaces to hyphens, collapse repeats. Twelve rows,
   hand-check every one.
2. Add `frontend/app/(shop)/product/[slug]/page.tsx` as the canonical route. Port the existing page:
   keep `revalidate = 300`, keep `generateMetadata`, keep the JSON-LD, keep the FP-Growth
   recommendation fetch and the fallback product query behaviourally identical. Only the lookup key
   changes.
3. Keep `frontend/app/(shop)/product/[id]/page.tsx`, look up by `id`, and `permanentRedirect()` to
   the slug route when found. This preserves live links and in-flight crawls.
4. Update every internal link generator. `grep -rn "/product/" frontend/` and fix all:
   `components/home/ProductGrid.tsx`, `components/home/MainPageClient.tsx`,
   `app/(shop)/product/[slug]/components/RelatedProducts.tsx`,
   `app/(shop)/cart/components/CartBundlingSuggestion.tsx`, `app/(shop)/orders/components/*`,
   `app/(shop)/order-success/page.tsx`.
5. **Do not change the API contract.** The analytics endpoints key off `nama_produk`. Add `slug` to
   the recommendation payload alongside `id`; never replace `id`, because the cart and product
   components consume it.

**Gate:** the UUID URL returns 308 to the slug, the slug returns 200, the sitemap shows slugs, and
`backend/src/modules/analytics/analytics.service.spec.ts` still asserts `id` is present. The backend
suite currently has 192 tests across 12 files, all passing. Keep it passing, report the new count.

### Track A3. Rendering and metadata

- **Prerender (G1).** Add `generateStaticParams` to the product route, returning all products.
- **Fix U1 properly.** If the metadata is genuinely absent, the `generateMetadata` call is being
  deferred by a Suspense boundary. Read `node_modules/next/dist/docs/` for this version's
  streaming-metadata rules before guessing. If Googlebot sees everything, document it and add a
  monitoring assertion so a future refactor cannot break it silently.
- **Author the descriptions (G5).** Add `meta_description` to `produk` (migration
  `12-add-meta-description-to-produk.sql`). Write one real description per product, 140-155
  characters, naming the product and one distinguishing detail, with a Balikpapan or seasonal hook
  only where honest. Twelve products, twelve hand-written descriptions. Do not template them. Fall
  back to the slice only when the column is null. Do the same for the five legal routes and home.
  `app/(legal)/faq/page.tsx` already has a good one. Use it as the model.
- **og:type (G6).** Product pages use `website`, not `article`.
- **og:image dimensions (G7).** Either let the generated image from A1.1 handle it and drop the
  manual entry, or declare the true dimensions of the real asset. Declared numbers must match the
  file served.
- **Titles (U2).** Unique, under 60 characters, primary keyword first, brand last.

**Gates:** `npx next build` route table shows the 12 product paths prerendered. All 12 descriptions
print with character counts between 120 and 160, none ending mid-word. A loop over the six static
routes prints six distinct titles. Note explicitly that `curl` cannot prove OG correctness. Use the
Facebook Sharing Debugger and the X Card Validator, and paste what they report.

### Track A4. Structured data (G10, G11, G12, G13)

Build `frontend/components/seo/StructuredData.tsx`, one typed component per type, each emitting
`<script type="application/ld+json">` with `<` escaped as `\u003c` exactly as the existing code does.

**A4.1 One connected graph at the root.** Emit once from `frontend/app/layout.tsx`:
- `Organization` with `@id` `https://www.dapoerdjawa.my.id/#organization`, `name`, `alternateName`,
  `url`, `logo`, `sameAs` the three social URLs already published in
  `components/layout/Footer.tsx`, and a `contactPoint` from the WhatsApp number. Do not add `sameAs`
  entries for anything that is not unambiguously the same entity.
- `Bakery` (a `LocalBusiness` subtype) with `@id` `...#localbusiness`, `parentOrganization` pointing
  at the Organization `@id`, `address` as `PostalAddress`, `geo`, `openingHoursSpecification`,
  `priceRange`, `telephone`, `areaServed`, `image`, `url`.
- Reference both by `@id` from every other node rather than redefining them.
- Remove the now-duplicated Bakery block from `components/home/MainPageClient.tsx`.

`geo` and `openingHoursSpecification` require real values. Get them from the owner. If they are
unavailable, omit the keys. **Never invent coordinates or hours.** Wrong geo is worse than none.

**A4.2 Product, Offer, AggregateRating, Review.** Keep `Product` with `name`, `description`, absolute
`image` URLs, `sku`, `brand`, `category`. Replace the bare `AggregateOffer` with both an
`AggregateOffer` (`lowPrice`, `highPrice`, `priceCurrency: 'IDR'`, `offerCount`, `availability`) and
an `offers` array of individual `Offer` nodes, one per variant, each with `sku`, `price`,
`priceCurrency`, `availability` from `stok`, `url` (the slug), `itemCondition`. When
`reviewsRes.data.length > 0`, add `aggregateRating` (`ratingValue`, `reviewCount`, `bestRating: 5`)
and a `review` array with `author`, `datePublished`, `reviewRating`, `reviewBody`. **Never emit
ratings from zero reviews, never round up, never invent a reviewer.** Exclude any seeded or
placeholder rows and say so.

**A4.3 FAQPage.** Extract the question and answer pairs from the `<FAQ />` client component into
`frontend/lib/faq.ts`, and have both the UI and the JSON-LD read from it so they cannot drift.
Answers must be the visible text, not a summary. This module is also the source for the GBP Q&A seed
in 7.1 and the informational pages in Track B.

**A4.4 BreadcrumbList everywhere.** `frontend/components/ui/Breadcrumbs.tsx` already builds the
JSON-LD. Render it on the product route, all five legal routes, and every Track B route, with a real
hierarchy (Home > Category > Product).

**Gate:** Rich Results Test and Schema Markup Validator output pasted for home, one product and FAQ.
`curl -sS <product-url> | grep -c 'application/ld+json'` shows the expected count. A type that fails
validation is not done.

### Track A5. Performance

- **LCP (G8).** In `frontend/components/home/HeroCarousel.tsx`, give the active slide's image
  `fetchPriority="high"` and `loading="eager"`, keep `loading="lazy"` on the inactive slides, and cap
  the resolved src at `w=1920` instead of `w=3840`. The hero renders at 1600px maximum.
- **Images.** Confirm every `<Image>` has an accurate `sizes`. The card grids already use
  `(max-width: 768px) 50vw, 25vw`. Audit the rest. Add `placeholder="blur"` with a real blurDataURL
  on the hero and gallery images where it will not cause layout shift.
- **Fonts.** `next/font` with the Inter variable is already correct and preloaded. Leave it.
- **Bundle (U4).** Measure before and after. If first-load JS on a route passes roughly 250KB
  gzipped, name the largest client component on that route. Do not optimise blindly.

**Gate:** PageSpeed Insights, mobile, for `/` and one product URL, before and after, with LCP/INP/CLS
and the identified LCP element. Field data needs traffic and 28 days. Lab data is what you report
now, and say so.

### Track A6. Regression harness

`frontend/scripts/seo-check.mjs`, taking a base URL, exiting non-zero on failure, asserting:
- `robots.txt` returns 200 and contains the Sitemap line
- `sitemap.xml` returns 200, parses, every `<loc>` returns 200, no noindex URL present
- `/` returns 200 with title, description, canonical and og:title
- one product URL returns 200 with title, canonical, Product JSON-LD and a valid AggregateOffer
- `/og-image.png` and `/placeholder.png` are not referenced in the HTML of `/`
- every `img src` and `srcset` URL on `/` and one product page returns 200
- `/dashboard` and `/cart` carry `robots: noindex`
- every JSON-LD block present parses as valid JSON
Add `"seo:check": "node scripts/seo-check.mjs"` to `frontend/package.json` and call it from
`.github/workflows/ci.yml` after the existing build step, against the production URL.

**Gate:** run against production and paste the output. Then break one assertion locally and show the
script catching it.

### Track A7. Working method

1. `git checkout -b seo/overhaul` before the first edit.
2. Capture a baseline first, into `.seo-baseline/` which goes in `.gitignore`:
   ```
   curl -sS  https://www.dapoerdjawa.my.id/            > .seo-baseline/home.html
   curl -sS  https://www.dapoerdjawa.my.id/robots.txt  > .seo-baseline/robots.txt
   curl -sS  https://www.dapoerdjawa.my.id/sitemap.xml > .seo-baseline/sitemap.xml
   curl -sSI https://www.dapoerdjawa.my.id/            > .seo-baseline/headers.txt
   curl -sS  https://www.dapoerdjawa.my.id/product/<one-real-uuid> > .seo-baseline/product.html
   ```
3. One track at a time. Each ends with its gate actually executed and its real output pasted.
4. Never batch two tracks behind one verification. If a gate fails, fix it before moving on.
5. For anything requiring production deployment, say so and state the exact post-deploy check. Do
   not mark it done.
6. Final regression: `cd backend && npm test`, then in `frontend`: `npm run lint`,
   `npx tsc --noEmit`, `npx next build`, `npx playwright test`, `npm run seo:check`.

---

## 7. Owner-side surfaces - highest leverage, no code required

These cannot be implemented in the repository. They are the largest single opportunity in this
document, so write a precise brief for the owner and track them as first-class workstreams.

### 7.1 Google Business Profile

This is what puts DapoerDjawa into the aggregator listicles from 3.2, and it is the local-pack
eligibility gate. Prepare a written plan covering:

```
Primary category      The single most accurate one. Strongest ranking factor after proximity.
                      Verify exact current category names in the GBP UI.
Secondary categories  Accurate ones only. Over-categorising dilutes relevance.
Business name         The real name. Keyword-stuffed names ("DapoerDjawa Kue Kering Balikpapan
                      Terbaik") violate guidelines and risk suspension.
Address               Exact, matching the schema in A4.1 and every citation.
Service area          The districts genuinely served.
Hours                 Real hours including special holiday hours. Must match
                      openingHoursSpecification in the schema.
Phone                 One number, identical everywhere.
Website               https://www.dapoerdjawa.my.id  (www, https, no trailing slash)
Products              Add the 12 products with real prices. GBP product entries feed the
                      knowledge panel and local queries.
Services              Categories such as hampers only if genuinely offered.
Attributes            Halal, takeaway, delivery, online orders, and any others that genuinely
                      apply. Wrong attributes are worse than absent ones.
Photos                Cadence plan: exterior, interior, team, products, packaging, and one photo
                      per product. Regular uploads correlate with more direction requests.
Videos                Short product or process clips. Currently an underused signal.
Q&A                   Seed the real questions from 5.3, answered in the owner's voice. Then
                      monitor and answer new ones.
Posts                 Cadence tied to the seasonal calendar: Lebaran, Imlek, Natal.
Reviews               A specific, compliant ask-flow for happy customers. Never buy, never
                      incentivise, never gate. See 15.1.
Messages              Enable and respond.
```

### 7.2 Citations and NAP consistency

Name, address and phone must match character for character across GBP, the website schema, the
footer, and every directory. Inconsistent NAP is a direct local-ranking drag.

Targets in priority order: Google Business Profile, the marketplace storefronts already in use
(Shopee, Tokopedia), Instagram and TikTok bios, GoFood and GrabFood if listed, Apple Maps, Bing
Places, Facebook, and any Indonesian business directory that accepts a free listing. Do not spam
low-quality directories.

### 7.3 Marketplace and delivery surfaces

The thesis goal is to reduce marketplace dependence. That is correct for margin and wrong for
discovery. Shopee, Tokopedia, GoFood and GrabFood listings rank for local commercial queries and
feed the aggregators. Keep them, keep them accurate, and treat store presence on them as an
acquisition channel that the website then converts. Do not try to remove them. Reconcile them with
the site via consistent NAP and links back where the platform permits.

### 7.4 Search Console and Bing Webmaster Tools

Owner-only clicks. Prepare the verification artefact (meta tag or HTML file in `frontend/public/`),
submit `sitemap.xml` in both, and set the target country to Indonesia. Then, and only then, does real
keyword data exist. Feed it back into 5.6.

**Gate:** the verification file returns 200, and the report states explicitly which steps remain
owner-only.

---

## 8. Track B - Content surface

This is the actual answer to visibility. Track A makes the site eligible. Track B makes it
competitive. Build real pages, one at a time, each with authored copy, its own OG image, valid
JSON-LD, and a place in the sitemap.

Content rules, all non-negotiable:
- Written for the query, not templated to it. No city-name swapping.
- Minimum 300 words of genuinely useful Indonesian copy per page. No padding.
- Every claim verifiable. Numbers and dates where you have them.
- Passage structure: a question-shaped heading followed by a self-contained 40-80 word answer. This
  is what AI engines lift, and it also reads well to humans.
- **Lead with the answer.** The first 100-200 words must directly answer the page's question.
  Anything buried under preamble gets skipped by readers and by extraction pipelines alike.
- Plain hyphen, no em dash. Formal register per 1.1.

### 8.1 Service pages

```
/hampers               Seasonal and corporate hampers. Composition, price tiers computed from
                       real variant prices, what is inside, customisation, lead time, ordering
                       flow.
/hampers-lebaran       Lebaran specific. Ordering deadlines, which products ship well, delivery
                       timing.
/hampers-natal         Same shape, different occasion.
/hampers-imlek         Same shape, different occasion.
/custom-order          Only if the owner confirms custom orders are offered. See 3.4.
/delivery-balikpapan   Delivery coverage with real distinct information per district. This is
                       where district intent lives, deliberately in one substantial page rather
                       than five thin ones. See 5.4.
```

### 8.2 Category pages

```
/kue-kering            Category landing for the 12 products. Real copy, not a bare grid.
/kue-kering-kaleng     Tinned gift sets.
```

### 8.3 Informational hub - the pages that do double duty

One substantial page or a small cluster from the 5.3 harvest, in the owner's voice, with the real
shelf-life facts:

```
/panduan/kue-kering-tahan-berapa-lama
/panduan/cara-menyimpan-kue-kering
/panduan/kue-kering-untuk-hajatan
/panduan/kue-kering-untuk-snack-box
/panduan/kue-kering-khas-kalimantan-timur
```

Each is simultaneously classic SEO (real demand, no local competition) and GEO (the exact
question-shaped, factual, citable format AI engines quote). This is the cheapest content in the plan
and it works twice.

### 8.4 FAQ expansion

Extend `frontend/lib/faq.ts` with the buying-intent questions: pengiriman, ketahanan produk, cara
pemesanan, pembayaran, kustomisasi, minimum order, pengiriman luar kota. Answers 40-80 words,
honest, specific. This single module feeds the FAQPage schema (A4.3), the GBP Q&A seed (7.1), and
the informational pages above.

### 8.5 Internal linking (G9)

- Expand `frontend/components/layout/Navbar.tsx` from two anchors to a real menu: Kue Kering,
  Hampers, Panduan, Tentang, Kontak. Preserve the mobile menu behaviour and the existing ARIA
  labels, which are already correct.
- Every product page links to its category, to the relevant hampers page, and to 3 to 6 related
  products. The FP-Growth recommendations cover related products; add the category and service links
  alongside them.
- Every new page links to at least three products and back to the catalogue.
- Footer: keep the five legal links, add the new service and panduan pages.
- Descriptive anchor text. No "klik di sini".

**Track B gate, per page:** 200 status, unique title and description, JSON-LD validates, appears in
`sitemap.xml`, and a reported word count of at least 300 words of unpadded copy written for that page
specifically.

---

## 9. The answer-engine layer - AIO, AEO and GEO

AI Overviews, AI Mode, ChatGPT with search, Perplexity, Copilot and Gemini sit above the ten blue
links. They do not rank pages. They retrieve passages, judge whether each one answers a question
cleanly, and quote the survivors with attribution. The unit of visibility has moved from the page to
the passage.

Three overlapping disciplines cover this, and they are not interchangeable:

```
AIO   AI optimisation      infrastructure: is the machine allowed in, and can it parse you
AEO   answer engine opt.   content format: is there a passage worth quoting
GEO   generative engine    off-site: is the claim corroborated somewhere the model trusts
```

All three sit on top of Track A and Track B. They do not replace classic SEO; the research is
consistent that AI answer surfaces depend on the same crawl, index and quality systems. A page that
cannot be fetched and rendered is never a candidate for citation. Do the foundational work first.

**Honesty rule for this whole section.** The AI-search field is young, vendor claims are inflated,
and the credible studies contradict each other by an order of magnitude. Where a claim below rests on
measurement, the source is named. Where it rests on practitioner consensus or on a platform's own
statement, that is said. Where it is unknown, it is marked unknown. Do not turn any of this into a
confident assertion in the final report.

---

## 9.0 The mechanism everything else serves - query fan-out

Read this before the three tracks, because it changes what you build.

**Query fan-out** is the process by which an AI search engine turns one user question into many
related searches before it writes an answer. Practitioner estimates put it at roughly eight to twenty
or more background sub-queries per prompt; Google has not published an exact count. The industry term
is shorthand. The formal names in platform documentation are query decomposition, multi-query
retrieval, query rewriting or expansion, iterative retrieval, and agentic planning.

It is not a rumour. Google patent US11663201B2, "query variant generation", describes a system that
takes a single query, generates related query variants with a trained generative model, issues each
separately, and synthesises the combined results. That is fan-out with a different label.

Used by: Google AI Overviews, Google AI Mode, Gemini, ChatGPT, Perplexity, Microsoft Copilot, Grok.

**The consequence for this site is structural.** You do not win by owning one page for one query. You
win by owning the cluster of sub-queries the fan-out produces, because the engine will look for an
answer to each of them and will cite whichever source answers each part most cleanly.

So: for every head query worth targeting, enumerate the sub-queries the engine is likely to generate,
and confirm that an answer to each exists somewhere on the site. Where it does not, that is the next
page or the next FAQ entry.

Worked example for this business. Take `hampers lebaran balikpapan` and fan it out:

```
head query: hampers lebaran balikpapan

likely sub-queries the engine generates, each needing an on-site answer:
  harga hampers lebaran di Balikpapan
  isi hampers lebaran yang bagus apa saja
  kapan harus pesan hampers lebaran
  berapa lama kue kering bertahan di dalam hampers
  toko hampers lebaran terdekat di Balikpapan
  hampers lebaran untuk keluarga atau kerabat
  hampers lebaran budget dua ratus ribu
  hampers lebaran bisa dikirim luar kota
  apa itu hampers dan bedanya dengan parcel
```

Nine sub-queries, one page that answers all nine, each as a question-shaped heading followed by a
short self-contained answer. That single page is now a candidate for every one of those retrieval
calls. A page that only says "beli hampers lebaran di DapoerDjawa" is a candidate for none of them.

**Gate:** a fan-out map exists for the five head queries in 5.1, each expanded to five or more
sub-queries, and each sub-query is marked as covered, planned, or deliberately refused.

---

## 9.1 Track C - AIO (AI optimisation): access and parseability

This track answers one question: can an AI system fetch this page, understand what is on it, and
extract a clean fact from it.

**C1. Crawler access, by name.**
A1.4 sets robots.txt. This is the AI-specific half. Confirm each crawler you want is explicitly
allowed, and verify at Cloudflare that bot protection and AI Crawl Control are not overriding
robots.txt. That is a dashboard check, and it is the single most common silent failure in this track.

The crawlers worth an explicit rule, and what each one feeds:

```
Googlebot                Google Search, and the index AI Overviews and AI Mode retrieve from
Google-Extended          Gemini training and grounding. Allowing it does NOT affect Search ranking
Bingbot                  Bing, and the index Copilot retrieves from
OAI-SearchBot            ChatGPT search index. The one that gets you cited in ChatGPT
ChatGPT-User             ChatGPT fetching a page a user pointed it at
GPTBot                   OpenAI model training. Separate decision from OAI-SearchBot
ClaudeBot                Anthropic crawl
Claude-User              Anthropic fetching on a user's behalf
Claude-SearchBot         Anthropic search index
PerplexityBot            Perplexity index. The main citation path there
Perplexity-User          Perplexity fetching on a user's behalf
Applebot                 Siri and Spotlight
Applebot-Extended        Apple intelligence features. Training-class, not retrieval-class
Meta-ExternalAgent       Meta AI
Amazonbot                Alexa and Amazon AI surfaces
DuckAssistBot            DuckDuckGo AI answers
CCBot                    Common Crawl, which many models train on
```

Verify the exact, current list against Cloudflare's AI Crawl Control bot reference before writing the
rules. Names change, new ones appear, and a stale list is worse than a short accurate one.

Decision rule: allow the retrieval-class crawlers, because being cited is the entire point of this
section. Treat the training-class ones (`GPTBot`, `Google-Extended`, `Applebot-Extended`, `CCBot`) as
a separate, deliberate choice for the owner, not a default. Say which is which rather than lumping
them together.

**C2. Bot analytics.** Enable bot visibility at the edge (Cloudflare) or in server logs, and record
which AI crawlers actually fetch the site and how often. This is the cheapest possible evidence that
the access work landed, and it is first-party data. An empty AI-crawler log after a month is a real
finding, not a non-event.

**C3. Structured data as the entity layer.**
The honest state of the evidence, because the vendors overclaim here:

```
CONFIRMED   Google Search team, April 2025        structured data gives an advantage in search
CONFIRMED   Fabrice Canel, Microsoft Bing, Mar 2025  schema helps Microsoft's LLMs understand
                                                     content for Copilot
UNKNOWN     ChatGPT, Perplexity                    neither has publicly confirmed whether they
                                                  preserve or use schema during extraction
NO EFFECT   Search/Atlas, December 2024            no correlation between schema coverage and
                                                  citation rates across the sample
POSITIVE    BrightEdge, 2025 to 2026               sites with structured data plus FAQ blocks saw
                                                  around a 44 percent lift in AI citations
POSITIVE    Nature Communications, February 2024   LLMs extract information more accurately from
                                                  structured prompts with defined fields than
                                                  from unstructured instructions
```

Read together: schema does not buy citations, and it does improve extraction accuracy and entity
clarity for the platforms that confirm using it. It is infrastructure, not a lever. Build it properly
and do not expect a number to move because of it.

What "properly" means here, and it is a change from a pile of separate script tags to one graph:

- Emit a single `<script type="application/ld+json">` at the root containing a `@graph` array.
- Every node gets a stable `@id` that is a real URL fragment, and nodes reference each other by `@id`
  rather than being redefined. Page-level nodes (`Product`, `FAQPage`, `BreadcrumbList`, `Article`)
  reference the same Organization and LocalBusiness `@id` values.
- The graph, at minimum: `Organization`, `Bakery` (LocalBusiness subtype), `WebSite`, and then
  per-route `Product` + `Offer`, `FAQPage`, `HowTo`, `Article`, `ItemList`.
- Three things matter more than coverage: entity definition (who and what exists on the page),
  attribute clarity (which property belongs to which entity, especially price, availability, rating),
  and entity relationships (`offeredBy`, `brand`, `author`, `sameAs`, `parentOrganization`).
- Consider `hasMerchantReturnPolicy` and `shippingDetails` on the `Offer` nodes. They are real
  properties, they are visible facts the business already publishes in the return policy page, and
  they feed merchant-listing surfaces.
- Skip `WebSite` `SearchAction`: the site has no search endpoint, and inventing one would be a false
  claim in structured data.
- Add `Person` for the owner as the business's `founder` and as `author` on the `Article` nodes, and
  get the real name and a one-line real credential. Do not invent qualifications. E-E-A-T is a
  framework for human raters, not a ranking factor you set, but a named, checkable author is a real
  trust signal and it feeds entity disambiguation.

**C4. Chunking your own content.**
Extraction pipelines lift passages, not pages. So make passages:
- Question-shaped `<h2>` or `<h3>`, then a self-contained 40 to 80 word answer directly beneath it.
  No preamble between heading and answer.
- Never put an answer inside a tab, an accordion that is collapsed in the HTML, a carousel that
  requires JS, an image, or a PDF. If it is not plain text in the fetched HTML, assume it does not
  exist.
- Tables extract well. Variant comparison, price tiers, storage times, delivery windows.
- Keep lists short and parallel. A fourteen-item list is a passage nobody quotes.
- The `curl` test is the gate: fetch the page with no JS and confirm every answer is present in the
  HTML you get back. If the prose only exists after hydration, it is not extractable.

**C5. Machine surfaces worth having.**
- `sitemap.xml` with real `lastmod` and image entries (A1.3).
- `IndexNow` on publish (A1.5).
- An RSS or Atom feed for the panduan cluster, at `/panduan/rss.xml`. Feeds are a durable, cheap,
  machine-readable surface and many agents and news readers consume them.
- `llms.txt`. Publish it because it is nearly free, and label it honestly in the report as
  unproven: Ahrefs analysed 137,000 domains publishing one and found 97 percent received zero
  traffic in May 2026, while 96 percent of the requests that did arrive came from bots the file was
  not written for. Search Engine Land ran a controlled ten-site experiment and could not attribute
  any AI-traffic change to it. Google has never committed to reading it. Note that practitioner
  sources rate it as a standard practice; the measurement does not support the rating. Do it last,
  do it cheaply, and do not let it displace a Track B page.
- Do NOT create `/.well-known/ai.txt`. It is not a standard, no major platform consumes it, and
  publishing one is cargo cult. If you see it recommended, it is a vendor selling a service.

**C6. Measure AI referral traffic.** Segment referrers in analytics for the AI surfaces:
`chatgpt.com`, `chat.openai.com`, `perplexity.ai`, `gemini.google.com`, `copilot.microsoft.com`,
`claude.ai`, `you.com`. AI referral volume is small and noisy; treat it as a directional signal, not
a KPI, and say so in the report.

**Gate:** robots.txt output pasted showing the explicit AI crawler rules; the Cloudflare AI
crawl-control setting stated as verified or as unverifiable from here; the single `@graph` JSON-LD
validated in the Rich Results Test; the no-JS `curl` test passed on one Track B page; bot analytics
enabled with a baseline note.

---

## 9.2 Track D - AEO (answer engine optimisation): content that gets quoted

This track is about the shape of the writing. It applies to every Track B page and every product page.

**D1. Lead with the answer.** The first 100 to 200 words must answer the page's question directly.
Anything buried under preamble is skipped by readers and by extraction pipelines alike. This is the
most commonly cited AEO rule and it is also just good writing.

**D2. Define in 40 to 60 words, immediately under the heading.** Practitioner consensus converges on
a 40 to 60 word definition block placed directly after a question-shaped heading. It is short enough
to be lifted whole and long enough to stand alone. Every panduan page opens with one.

**D3. Atomic facts.** One fact per sentence. Language models extract sentences, not paragraphs, so a
sentence carrying three facts is a sentence that gets dropped or garbled. Split them.

```
weak    Nastar Classic dan Kastengel Keju masing-masing dijual mulai Rp70.000 dan
        Rp75.000 untuk ukuran 300gr, sementara ukuran 500gr dijual Rp110.000 dan
        Rp120.000.

strong  Nastar Classic 300gr dijual Rp70.000.
        Nastar Classic 500gr dijual Rp110.000.
        Kastengel Keju 300gr dijual Rp75.000.
        Kastengel Keju 500gr dijual Rp120.000.
```

**D4. Citeable quotes.** Named, attributable quotes are among the highest-weighted text types in
citation. A quote from the owner, with her name and her role, saying something specific and true about
why a product is made a certain way, is worth more than any amount of marketing copy. Collect these
from Ibu deliberately, by interview, and attribute each one. Do not write quotes and put them in her
mouth; ask, transcribe, attribute.

**D5. Named entity density.** Name the products, the place, the occasion, the variety, the people. "Kue
kering premium" is a string. "Nastar Classic dengan selai nanas yang dimasak sendiri, dibuat di Perum
BDS 2 Balikpapan sejak 2020" is a set of entities a model can attach to reality. Do not name
competitors in a way that reads as marketing, but do use the real, specific nouns of the trade:
nastar, kastengel, putri salju, sagu keju, lidah kucing, selai nanas, keju cheddar, toples kaleng.

**D6. The question library.** Build one file, `frontend/lib/questions.ts`, holding every question the
business answers, with its answer, the route it renders on, and whether it came from the 5.3 harvest,
the 9.0 fan-out map, or an interview. The FAQ component, the FAQPage JSON-LD (A4.3), the GBP Q&A seed
(7.1) and the panduan pages all read from it. One source, four surfaces, no drift.

**D7. Format palette.** Rotate deliberately rather than writing every page as prose:
```
definition block      what is X
numbered process      cara memesan, cara menyimpan (also HowTo schema)
comparison table      300gr vs 500gr, varian mana untuk apa
price table           harga per varian
FAQ block             buyer questions
pros and cons         honest, including when a product is not the right choice
storage guide         shelf life, conditions, what degrades it
ordering timeline     kapan pesan untuk Lebaran, lead time
```
The pros-and-cons format with a genuine "this is not for you if..." line is the strongest trust
signal available to a content page and almost nobody in this market does it.

**D8. Freshness, honest.** Add `datePublished` and `dateModified` to the panduan and service pages,
render the modified date visibly, and update it when the content actually changes. A date that moves
on every deploy is a date Google learns to ignore, and a date that never moves on seasonal content is
a lie the reader can see.

**D9. What AEO does not need.** Keyword density targets. Meta keywords. Repeating the question in
five near-identical phrasings. A wall of headings with no answers under them. All of it is noise, and
some of it is a spam signal.

**Gate:** for each Track B page, the first 200 words printed and shown to answer the page's question;
the definition block word-counted; the question library file exists and is consumed by both the UI
and the JSON-LD; one table and one pros-and-cons block shipped.

---

## 9.3 Track E - GEO (generative engine optimisation): corroboration and measurement

This track is about everything that happens off the site, plus the measurement that tells you whether
any of it worked.

**E1. Corroboration beats assertion.**
A model trusts a claim it finds on sources it already trusts. Your own page saying DapoerDjawa makes
the best nastar in Balikpapan is worth nothing. The same claim appearing independently on a
marketplace review page, a local food listicle, a community answer, or a YouTube description is worth
something. This is the honest counterpart to Track D, and it is why Track D alone will not be enough.

Where consideration-stage answers actually get sourced, per current practitioner consensus:
```
Reddit and forums        heavily cited for "which is best" and "is X any good" questions
YouTube                  video descriptions and titles are cited; transcripts are indexed
Review platforms         marketplace reviews, Maps reviews, directory entries
Listicles and blogs      editorial roundups, including the AI-generated POI aggregators from 3.2
Wikipedia and wikis      entity grounding, hard to earn, high value if earned
Q&A communities          Quora, StackExchange-family, and local equivalents
News and local media     Balikpapan food coverage
```
Indonesian equivalents worth naming rather than leaving abstract: Kaskus and Reddit communities,
Kompasiana, blog detik, local Balikpapan food accounts and portals, YouTube review channels, and the
marketplace review surfaces already in use (Shopee, Tokopedia, GoFood). Every mention must be real
and accurate. Manufactured or paid mentions are the same door as bought links.

**E2. The entity home page.**
One canonical page that defines the business: who, where, since when, what is made, how it is made,
who makes it, what it does not do, and every verifiable identifier. The About section currently on the
homepage is the seed of this. It should be substantive enough that a model reading only that page
could answer "what is DapoerDjawa" correctly. Link it from the Organization `@id`.

**E3. Fix what other people say about you.**
The aggregators in 3.2 and the marketplace storefronts will be quoted about this business whether you
like it or not. So audit them: correct hours, correct address, correct products, correct prices,
current photos, responded reviews. An aggregator page with a stale address is a machine-readable
falsehood about the business, and it will be repeated.

**E4. Share of voice measurement.**
This is the discipline's real KPI. The formula in common use:

```
AI share of voice = (your brand mentions / total category mentions) x 100
```

Track the same fixed prompt set across engines on a fixed cadence, and record brand mentions,
citation sources, and which competitors appear. Critically, track across engines rather than one: a
2026 Writesonic study of 161,286 prompts found ChatGPT, Gemini, Perplexity and Google AI Overviews
cited the same domains in only **3.8 percent** of cases. Visibility on one engine tells you nothing
about the others.

Suggested prompt set, drawn from the 5.1 and 5.3 clusters plus the 9.0 fan-out map:
```
tempat jual kue kering enak di Balikpapan
toko hampers kue kering Balikpapan
hampers lebaran Balikpapan rekomendasi
kue kering untuk hajatan di Balikpapan
berapa lama kue kering bertahan tanpa pengawet
kue kering khas Kalimantan Timur
```
Engines to run them against: Google AI Overviews or AI Mode, ChatGPT, Perplexity, Gemini, Copilot.

Record format, one row per prompt per engine per month:
```
date | engine | prompt | brand mentioned yes/no | position in the answer list |
sources cited | competitors mentioned | exact wording of any mention
```
Cadence: monthly, same setup each time. Do not build a scraper; manual is honest and sufficient at
this scale, and the cost of automating is not repaid at six prompts.

**E5. Tooling, and the free route.**
Paid AI-visibility tools exist and are named here so the owner can decide later: Profound, Peec AI,
Otterly.AI, Chatbeat, AthenaHQ, Semrush AI Visibility Toolkit, Ahrefs Brand Radar and Prompt
Tracking, LLM Pulse, Similarweb. Most offer a free tier or trial covering a handful of prompts and
engines.

Given no budget for paid services, the recommended route is the manual log in E4 plus whichever free
tier covers the most engines, and nothing more. Say this plainly in the report rather than
recommending a subscription.

**E6. Do not let the field's hype into the deliverable.**
Vendors claim three-times citation lifts from schema, guaranteed AI visibility, and proprietary
scores. The credible research contradicts a lot of it, and no standard AI-visibility score exists.
Report what was measured, label what was inferred, and mark what remains unknown. A GEO section full
of confident vendor numbers is worse than one that admits the field is unsettled.

**Gate:** the manual AI-visibility log exists with a dated baseline row per engine; the entity home
page exists and is linked from the Organization node; a list of at least ten named real-world
corroboration targets exists from 9.3 E1 and section 10 (Track F off-page); the aggregator and
marketplace audit
from E3 is complete with every inaccuracy found listed.

---

## 10. Track F - Off-page authority

The honest gap. On-page makes you eligible; authority makes you rank. There is no legitimate cheap
route, so this plan is deliberately small, slow and real.

```
PRIORITY  VEHICLE                                  RULE
1         GBP, citations, marketplace profiles      Consistency, not volume. Section 7.
2         Local editorial                           Balikpapan food coverage, city blogs,
                                                    community pages. Outreach, not payment, for
                                                    anything that would be a link scheme if
                                                    bought.
3         Genuine contributions                     Answer real questions in Indonesian food,
                                                    baking and gifting communities with accurate
                                                    information, naming the business only where
                                                    relevant.
4         A small number of real relationships      Suppliers, local businesses, event organisers.
                                                    Reciprocal mentions where genuinely mutual.
5         Owned properties already held             Instagram and TikTok are already running.
                                                    Keep NAP identical, link to the site where
                                                    allowed.
```

Explicitly excluded: purchased links, PBNs, link exchanges at scale, expired domain redirects,
comment and forum link injection, and any "100 backlinks for $20" offer. See section 15.

**Gate:** a written list of at least ten specific, named real-world targets with the outreach
approach for each, and a rule that nothing is bought. Progress is measured by mentions obtained, not
by a link count.

---

## 11. Track G - Measurement

**E1. Analytics (B3).** Wire Cloudflare Web Analytics first. Free, cookieless, and the CSP in
`frontend/next.config.ts` already allows `static.cloudflareinsights.com`, so no CSP change is needed.
Add the beacon in `frontend/app/layout.tsx` behind an env var so previews do not pollute the data.
Add GA4 only if the owner wants event-level funnel data, because it brings a consent requirement. If
you add it, extend the existing `components/layout/CookieConsent.tsx` rather than introducing a
second banner, and add the GA4 domains to the CSP `script-src` and `connect-src` allow-lists. The CSP
is strict enough that GA4 will fail silently without that.

**E2. Funnel events (G14).** `view_item` on product view, `add_to_cart` from the add-to-cart path,
`begin_checkout` on checkout, `purchase` on order-success. Read the values from the existing
components. Do not refactor their logic to obtain the events.

**E3. Search Console and Bing.** See 7.4.

**E4. Rank tracking.** A free-tier rank tracker or the Search Console query report. Because Google's
live results page is bot-walled from an automated environment, do not attempt to scrape it. Report
position data from Search Console, not from a scraper.

**E5. The monthly report.** One page: sessions, impressions, clicks, average position for the 5.1 and
5.2 clusters, GBP calls and direction requests, review count and average, and the AI visibility log
from C6. Month over month.

**Gate:** the beacon fires on a real page load, the GSC verification file returns 200, and the report
states explicitly which items remain owner-only.

---

## 12. Sequenced roadmap

Effort and impact, roughly ranked. Do not reorder without a reason you can defend.

```
RANK  ITEM                                        TRACK   EFFORT  WHY HERE
 1    Google Business Profile overhaul           7.1     Medium  Unlocks the aggregator listicles
                                                                from 3.2, the local pack, and a
                                                                large share of what AI answers
                                                                repeat about a local business.
                                                                Largest single lever, no code.
 2    Search Console and analytics               G       Low     Everything after this is blind
                                                                without it. Week one.
 3    Fix og-image and placeholder 404s          A1      Low     Broken on every page. Trivial.
 4    AI crawler rules plus bot analytics        C1,C2   Low     Without access nothing else in
                                                                section 9 can happen, and you
                                                                cannot tell whether it did.
 5    Query fan-out map for the head queries    9.0     Low     Decides the entire content plan.
                                                                Do it before writing a page, not
                                                                after. Cheap and load-bearing.
 6    Question library file                      D6      Low     One source feeding FAQ schema,
                                                                GBP Q&A, product pages and
                                                                panduan. Start it in week one.
 7    Honest sitemap and lastmod                 A1      Low     Removes a sitewide signal loss.
 8    Product slugs and redirects                A2      Medium  Highest-value technical fix.
 9    Single @graph entity JSON-LD               A4, C3  Medium  Feeds disambiguation, the knowledge
                                                                panel, and entity clarity for the
                                                                platforms that confirm using it.
10    Twelve authored meta descriptions          A3      Low     Cheap, immediate CTR effect.
11    Prerender and metadata fix                 A3      Low     Removes cold renders, fixes U1.
12    Three panduan pages, AEO-formatted         B, 8.3  Medium  Cheapest content in the plan, does
                                                    9.2         double duty for classic SEO, AEO
                                                                and GEO.
13    Service and occasion pages                 B, 8.1  High    Where the winnable commercial
                                                                queries actually live. Answer the
                                                                fan-out sub-queries on each.
14    Entity home page                           E2      Low     One page a model can read to
                                                                learn what this business is.
15    Internal linking and nav                   B, 8.5  Low     Spreads authority over the new
                                                                surface.
16    IndexNow, redirects, robots hardening      A1      Low     Finishing work.
17    Review schema once real reviews exist      A4      Low     Locked to real data. Do not fake it.
18    Aggregator and marketplace fact audit      E3      Low     Fixes machine-readable falsehoods
                                                                about the business.
19    AI visibility baseline log                 E4      Low     Six prompts, five engines, one
                                                                sitting. Sets the starting number.
20    Performance pass                           A5      Medium  Protects the CTR the new titles earn.
21    seo-check harness and CI                   A6      Medium  Stops all of the above rotting.
22    Off-page corroboration outreach            F, E1   High    Slow, real, compounding. Start
                                                                early, expect results late.
23    llms.txt                                   C5      Low     Nearly free, measured as
                                                                ineffective. Do it last, expect
                                                                nothing, do not let it displace
                                                                a content page.
24    Monthly AI share-of-voice check            E4      Low     Monthly, manual, honest. The only
                                                                KPI this section has.
```

---

## 13. Report format

One markdown report. For every change:

```
Change | Files | Before | After | Evidence
```

**Evidence means real tool output**: curl output, validator results, build route tables, test counts,
PageSpeed numbers. Not a description of what you did.

Then:

- **Verified** - items with executed proof.
- **Unverified, post-deploy or owner-only** - each with the exact check to run and who runs it.
- **Gaps** - everything you could not do, and what blocks it.
- **Regression** - backend test count, lint, tsc, build, Playwright, seo-check.
- **Keyword to URL map** - from 5.6.

---

## 14. Definition of done

- Zero references to non-existent files.
- Every JSON-LD block validates in the Rich Results Test.
- Every internal link resolves.
- Every indexable page has a unique title, an authored description, a canonical and a working OG
  image.
- No indexable page returns a non-200 status. No noindex page appears in the sitemap.
- The Track B pages exist, each over 300 words of real copy, each mapped to a query in 5.6.
- `seo:check` passes against production and is wired into CI.
- The backend suite still passes with the same or greater test count.
- `frontend/AGENTS.md` guidance was followed for every Next.js API used.
- The query fan-out map exists for the five head queries in 5.1, and every sub-query is marked
  covered, planned or refused.
- A single validated `@graph` JSON-LD is emitted at the root, every node carries a stable `@id`, and
  no node redefines the Organization or LocalBusiness.
- Every answer on every Track B page is present in the no-JS HTML, proven by the `curl` test.
- The question library exists as one module and is consumed by the UI, the FAQPage JSON-LD and the
  GBP Q&A seed.
- AI crawler rules are in robots.txt, the Cloudflare AI crawl-control state is stated, and bot
  analytics have a recorded baseline.
- The AI visibility log has a dated baseline row per engine across the E4 prompt set.
- The entity home page exists and is linked from the Organization `@id`.
- No claim in the final report about AI search is stated more confidently than the evidence in 9.1
  C3 supports. Vendor figures are attributed, inferences are labelled, unknowns are marked.
- No constraint in section 1 was violated. State this explicitly and say how you verified it.

---

## 15. Explicitly forbidden

Cloaking in any form, including user-agent or IP-based content switching. Doorway pages, including
templated district or city pages that funnel to one page. PBNs, bought links, link exchanges at
scale, expired-domain redirects. Hidden text or links. Keyword stuffing. Scraped, spun, or
mass-generated content. Fake or incentivised reviews. Any Review or AggregateRating markup
unsupported by real reviews. Automated click or traffic generation. Hacking or injecting into any
third-party site.

Project-specific exclusions:

- Editing FP-Growth logic, the analytics service, or any recommendation API response shape.
- Adding any SEO dependency beyond `@next/bundle-analyzer` as a devDependency.
- Touching payment, shipping, order-state or auth logic.
- Committing to `main`. Work on a branch.
- Committing `.seo-baseline/`. Add it to `.gitignore`.
- Building an `/oleh-oleh-balikpapan` page as a primary target. Wrong intent, see 5.5.
- Building a custom cake page before the owner confirms custom cakes are offered, see 3.4.
- Inventing author quotes. Quote only what the owner actually said, transcribed and attributed. A
  fabricated testimonial is falsified evidence and it is a trust failure in exactly the layer that
  the AI tracks above depend on.
- Inventing credentials, certifications, awards, years of experience, or "since" dates that do not
  match the business record.
- Paying for AI mentions, review-farm placement, or any "get cited by ChatGPT" service. Same door as
  bought links, and the platforms purge for it.
- Publishing `/.well-known/ai.txt`. Not a standard, nothing consumes it, and it is a tell that the
  recommendation came from a vendor rather than from evidence.
- Stating AI-search claims more confidently than 9.1 C3 supports. No "schema triples citations", no
  "guaranteed AI visibility", no proprietary visibility score presented as a measurement.
- Stuffing a page with question-shaped headings that have no real answers under them. That is a thin
  content pattern and it is a scaled-content-abuse risk at volume.

### 15.1 Why the rules matter more here than usual

This domain is not a disposable SEO asset. It is the live object of an academic thesis: the running
system, the FP-Growth engine, the owner dashboard and the bundling recommendations are all cited as
evidence that the research produced a working artifact. It also carries real customer orders and a
real business.

A spam penalty therefore does two things at once. It removes the traffic, and it turns the
centrepiece of the research into something that has to be explained to a reviewer. Blackhat pays off
on portfolios of throwaway domains, where a burn is a cost of doing business and a new domain absorbs
the loss. There is one domain here and it cannot be migrated.

Two further findings from the November 2026 research, both of which cut against shortcuts:

**Expired domain abuse is now explicitly named in Google's spam policies**, and whole-domain 301
redirects no longer pass authority the way they used to. Practitioner reports from 2026 describe
Google quietly suppressing mismatched repurposed domains rather than issuing a visible manual action,
which means the failure mode is silent and looks like "SEO does not work here" rather than "you were
penalised". There is no upside worth that ambiguity on a domain you cannot replace.

**Google ran an aggressive purge of fake and incentivised Google Business Profile reviews through
2026**, with owners reporting reviews disappearing overnight and, in worse cases, profile
suspensions. For a local bakery the review surface is the highest-value asset in section 7. Protect
it by only ever asking real customers, never gating, never incentivising.

---

## 16. Reporting honesty requirement

If a check cannot be run, because it needs a deployment, an owner account, a dashboard click, or a
build you have not been authorised to run, say so plainly and name the check. Do not substitute
plausible-looking output for a result you could not produce.

A stated blocker is worth more than a tidy fiction. A fabricated validator result is worse than an
empty one, because it hides the work that still needs doing.

---

## 17. Source notes

Recon and research performed November 2026.

```
Google Search Central    Spam policies: cloaking, doorway abuse, expired domain abuse, hacked
                         content, hidden text and link abuse, keyword stuffing, link spam,
                         machine-generated traffic, scaled content abuse, site reputation
                         abuse, scam and fraud
Google Search Central    Site reputation policy update, 28 August 2026, including the EEA
                         enforcement change and the criteria Google applies
Google Search Central    Creating helpful, reliable, people-first content
Google                   Tips to improve local ranking on Google Business Profile
Google Business Profile  Review and user-contributed content policies
Google autocomplete      suggestqueries.google.com, hl=id, gl=id. 99 unique suggestions
                         harvested across 20 seed queries
Search index query pass  Player identification for the five commercial queries in 3.1
Ahrefs                   137,000-site llms.txt study, 97 percent of files received zero traffic
Search Engine Land       Ten-site controlled llms.txt experiment
Princeton, KDD 2024      Generative engine optimization: structural and citation changes and
                         their measured effect on visibility inside AI answers

Search Engine Land        Query fan-out guide: the behaviour, the eight-to-twenty-plus
                         sub-query estimate, and which engines use it
Google patent US11663201B2  "Query variant generation": one query, many variants, issued
                         separately, results synthesised
Search Engine Land        "How schema markup fits into AI search, without the hype": the
                         Search/Atlas no-correlation finding, the BrightEdge lift, the
                         Google April 2025 and Microsoft March 2025 confirmations, and
                         the platforms that have confirmed nothing
Nature Communications     February 2024 study on LLM extraction accuracy from structured
                         prompts with defined fields
Ahrefs                    137,000-site llms.txt crawl study
Search Engine Land         Ten-site controlled llms.txt experiment
Writesonic                Study of 161,286 prompts: ChatGPT, Gemini, Perplexity and AI
                         Overviews cited the same domains in only 3.8 percent of cases
Cloudflare                AI Crawl Control bot reference. Verify the current crawler names
                         and user-agent strings there before writing robots.txt rules
```

Live-SERP caveat, stated plainly: Google's search results page is bot-walled from this environment,
and Bing returned geographically incorrect results when queried from here. The competitive picture
in 3.1 therefore comes from a search index pass plus autocomplete data, not from a scraped Google
SERP. It identifies the players accurately and the precise ordering approximately. Confirm both in
Search Console once 7.4 is live.

---

# PART II - THE APPENDICES

Everything above is the plan. Everything below is the working material: enumerated maps, ready-to-
paste file contents, schedules, sheets, templates and runbooks. Nothing here is optional if you
intend to actually do the work rather than read about it.

Order of use: read 18 and 19 first, because they decide what gets built. Then 20 for the briefs.
Then 21 when you start writing files. Keep 23 open while working. Use 28 to prove things.

---

## 18. Appendix A - Complete keyword to URL map

Every harvested query, classified, with its target URL and its decision. This replaces the blank
keyword line in the original brief. 99 harvested suggestions plus 20 head terms.

Legend: bucket is own-first / build-for / informational / do-not-chase. "Status" is existing,
planned, or refused.

### 18.1 Head terms and local commercial

```
QUERY                                     BUCKET      TARGET URL                        STATUS
kue kering balikpapan                     own-first   /                                 existing
toko kue kering balikpapan                own-first   /                                 existing
kue kering khas balikpapan                own-first   /kue-kering                       planned
kue kering enak di balikpapan             own-first   /kue-kering                       planned
harga kue kering balikpapan               own-first   /kue-kering#harga                 planned
kue kering khas kalimantan timur          build-for   /panduan/kue-kering-khas-         planned
                                                      kalimantan-timur
toko kue balikpapan                       own-first   /                                 existing
toko kue balikpapan terdekat              own-first   /delivery-balikpapan              planned
toko kue balikpapan selatan               own-first   /delivery-balikpapan#wilayah      planned
toko kue balikpapan timur                 own-first   /delivery-balikpapan#wilayah      planned
toko kue balikpapan utara                 own-first   /delivery-balikpapan#wilayah      planned
toko kue balikpapan baru                  own-first   /delivery-balikpapan#wilayah      planned
toko kue balikpapan regency               own-first   /delivery-balikpapan#wilayah      planned
toko kue balikpapan permai                own-first   /delivery-balikpapan#wilayah      planned
toko kue balikpapan 24 jam                do-not-chase   not a service offered           refused
toko bahan kue balikpapan                 do-not-chase   wrong product (baking supplies)  refused
gambar kue kering kota balikpapan         build-for   gallery section on /kue-kering     planned
```

Note the district rows: all six point at ONE page with distinct anchored sections. That is the
doorway-safe shape. Do not split them into six URLs.

### 18.2 Hampers and gifting

```
hampers balikpapan                        own-first   /hampers                          planned
toko hampers balikpapan                   own-first   /hampers                          planned
jual hampers balikpapan                   own-first   /hampers                          planned
hampers kue balikpapan                    own-first   /hampers                          planned
hampers kue kering balikpapan             own-first   /hampers                          planned
hampers murah balikpapan                  own-first   /hampers#harga                    planned
hampers premium balikpapan                own-first   /hampers#harga                    planned
hampers lebaran balikpapan                build-for   /hampers-lebaran                  planned
hampers lebaran 2026 balikpapan           build-for   /hampers-lebaran                  planned
hampers natal balikpapan                  build-for   /hampers-natal                    planned
hampers imlek balikpapan                  build-for   /hampers-imlek                    planned
hampers buah balikpapan                   do-not-chase   not sold                        refused
tas hampers balikpapan                    do-not-chase   not sold                        refused
```

### 18.3 Occasion and seasonal

```
kue kering lebaran                        build-for   /kue-lebaran                      planned
kue lebaran                               build-for   /kue-lebaran                      planned
kue lebaran kering                        build-for   /kue-lebaran                      planned
kue lebaran kaleng                        build-for   /kue-kering-kaleng                planned
kue lebaran keju                          build-for   /kue-lebaran                      planned
kue lebaran coklat                        build-for   /kue-lebaran                      planned
kue lebaran apa saja                      informational /panduan/kue-lebaran-apa-saja   planned
kue lebaran jadul                         informational /panduan/kue-lebaran-apa-saja   planned
kue lebaran kaleng biru                   do-not-chase   decoration queries, no intent   refused
beli kue kering lebaran                   build-for   /kue-lebaran                      planned
jual kue kering lebaran                   build-for   /kue-lebaran                      planned
jual kue kering lebaran terdekat          own-first   /kue-lebaran                      planned
beli kue kering untuk natal               build-for   /hampers-natal                    planned
```

### 18.4 Hajatan and event supply - the under-served cluster

```
kue kering untuk hajatan                  build-for   /panduan/kue-kering-untuk-hajatan  planned
kue kering untuk hajatan pernikahan       build-for   /panduan/kue-kering-untuk-hajatan  planned
kue kering untuk hajatan yang tahan lama  build-for   /panduan/kue-kering-untuk-hajatan  planned
kue kering untuk hantaran lamaran         build-for   /panduan/kue-kering-untuk-hajatan  planned
kue kering untuk pengajian                build-for   /panduan/kue-kering-untuk-hajatan  planned
kue kering untuk suguhan tamu             build-for   /panduan/kue-kering-untuk-hajatan  planned
aneka kue kering untuk hajatan            build-for   /panduan/kue-kering-untuk-hajatan  planned
contoh kue kering untuk hajatan           build-for   /panduan/kue-kering-untuk-hajatan  planned
ide kue kering untuk hajatan              build-for   /panduan/kue-kering-untuk-hajatan  planned
rekomendasi kue kering untuk hajatan      build-for   /panduan/kue-kering-untuk-hajatan  planned
kue kering hajatan modern                 build-for   /panduan/kue-kering-untuk-hajatan  planned
kue kering hajatan sunda                  do-not-chase   regional cuisine, not this range refused
kue kering untuk snack box                build-for   /panduan/kue-kering-untuk-snack-box planned
kue kering untuk isian snack box          build-for   /panduan/kue-kering-untuk-snack-box planned
kue kering snack box                      build-for   /panduan/kue-kering-untuk-snack-box planned
```

Eleven queries, one page. Highest-value cluster in the harvest and nobody in Balikpapan is
publishing for it.

### 18.5 Informational - shelf life and storage

```
kue kering tahan berapa lama                     informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama
kue kering tahan berapa lama di kulkas           informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama#kulkas
kue kering tahan berapa lama di suhu ruang       informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama#suhu-ruang
kue kering tahan berapa lama di toples           informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama#toples
kue kering tahan berapa lama tanpa pengawet      informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama#tanpa-pengawet
kue kering tahan lama                            informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama
kue kering tahan lama untuk dijual               informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama#reseller
kue kering renyah tahan lama                     informational /panduan/cara-menyimpan-    planned
                                                                kue-kering
agar kue kering tahan lama                       informational /panduan/cara-menyimpan-    planned
                                                                kue-kering
resep kue kering tahan lama                      informational /panduan/cara-menyimpan-    planned
                                                                kue-kering
kue nastar tahan berapa lama                     informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama#nastar
kue putri salju tahan berapa lama                informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama#putri-salju
kue putri salju bertahan berapa lama             informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama#putri-salju
kue lidah kucing tahan berapa lama               informational /panduan/kue-kering-tahan-  planned
                                                                berapa-lama#lidah-kucing
```

Fifteen queries, two pages. This is the AI-citation surface: question-shaped, factual, quotable.
The shelf-life number the business already publishes is the citation hook.

### 18.6 Informational - provenance and trade terms

```
kue nastar berasal dari mana              informational /panduan/sejarah-kue-kering-       planned
                                                         indonesia
kue nastar dari mana                      informational same as above                       planned
kue nastar nanas lembut dan renyah tahan lama  informational shelf-life page                  planned
kue nastar                                 build-for   /kue-kering#nastar-classic        existing
kue nastar keju                           build-for   /kue-kering#kastengel-vs-nastar    planned
kue nastar coklat                         build-for   /kue-kering                        existing
kue nastar 1 kg                           do-not-chase   sold in 300gr and 500gr only    refused
kue nastar terdekat                       own-first   /kue-kering#nastar-classic        existing
kue putri salju                           build-for   /kue-kering                        existing
kue putri salju keju                      build-for   /kue-kering                        existing
kue putri salju pandan                    do-not-chase   variant not sold                refused
kue putri salju basah                     informational /panduan/cara-menyimpan-kue-kering  planned
kue putri salju bulat                     informational /panduan/cara-menyimpan-kue-kering  planned
kue putri salju resep                     informational /panduan/                            refused
kue putri salju in english                informational /panduan/                            refused
kue lidah kucing                          build-for   /kue-kering                        existing
kue lidah kucing keju                     build-for   /kue-kering                        existing
kue lidah kucing coklat                   do-not-chase   variant not sold                refused
kue lidah kucing harga                    own-first   /kue-kering                        existing
kue lidah kucing resep                    informational /panduan/                            refused
kue lidah kucing terdekat                 own-first   /kue-kering                        existing
kue lidah kucing warna warni              do-not-chase   variant not sold                refused
kue lidah kucing tahan berapa lama        informational /panduan/kue-kering-tahan-           planned
                                                         berapa-lama#lidah-kucing
kue sagu keju                             build-for   /kue-kering                        existing
kue sagu keju kemasan                     build-for   /kue-kering-kaleng                 planned
kue sagu keju toples                      build-for   /kue-kering-kaleng                 planned
kue sagu keju kalori                      informational /panduan/kandungan-dan-kalori-       planned
                                                         kue-kering
kue sagu keju viral                       informational voice-of-customer, not a page        refused
kue sagu keju meme                        do-not-chase   not commercial                   refused
kue sagu keju resep                       informational /panduan/                            refused
kue kering kacang                         build-for   /kue-kering                        existing
kue kering kelapa                         do-not-chase   variant not sold                refused
kue kering sagu gula merah                do-not-chase   variant not sold                refused
kue kering dari tepung ararut             do-not-chase   not used in this range          refused
kue kering khas bugis                     do-not-chase   regional cuisine, not this range refused
kue kering khas sulawesi                  do-not-chase   regional cuisine, not this range refused
kue kering bugis                          do-not-chase   regional cuisine, not this range refused
kastengel                                 build-for   /kue-kering#kastengel             existing
kastengel keju                            build-for   /kue-kering#kastengel             existing
kastengel premium                         build-for   /kue-kering#kastengel             existing
kastengel adalah                          informational /panduan/kue-kering-istilah        planned
kastengel coklat                          do-not-chase   variant not sold                refused
kastengel cake                            do-not-chase   product mismatch                refused
kastengel dari mana                       informational /panduan/sejarah-kue-kering-       planned
                                                         indonesia
kastengel biasanya dipanggang sampai      informational /panduan/                            refused
kastengel resep                           informational /panduan/                            refused
```

### 18.7 Packaging and format

```
kue kering kaleng                         build-for   /kue-kering-kaleng                planned
kue kering kaleng lebaran                 build-for   /kue-kering-kaleng                planned
kue kering kaleng murah                   build-for   /kue-kering-kaleng#harga          planned
kue kering kaleng besar                   build-for   /kue-kering-kaleng                planned
kue kering kaleng bulat                   build-for   /kue-kering-kaleng                planned
harga kue kering kaleng                   build-for   /kue-kering-kaleng#harga          planned
beli kue kering kiloan                    do-not-chase   sold by weight in jars only     refused
jual kue kering kiloan terdekat           do-not-chase   not offered                     refused
beli toples kue kering dimana             do-not-chase   container retail, not this range refused
kue kering kaleng biru                    do-not-chase   decoration query, no intent     refused
kue kering kaleng merah                   do-not-chase   decoration query, no intent     refused
kue kering monde kaleng                   do-not-chase   competitor brand                refused
kue kering nissin kaleng                  do-not-chase   competitor brand                refused
```

### 18.8 Buying intent, generic

```
beli kue kering                           build-for   /                                 existing
beli kue kering terdekat                  own-first   /delivery-balikpapan              planned
beli kue kering dimana                    informational /panduan/cara-menyimpan-kue-kering  refused
tempat beli kue kering terdekat           own-first   /                                 existing
jual kue kering                           build-for   /                                 existing
jual kue kering terdekat                  own-first   /delivery-balikpapan              planned
pesan kue kering                          build-for   /                                 existing
pesan kue kering terdekat                 own-first   /delivery-balikpapan              planned
```

### 18.9 Out of market - refused by design

```
jual kue kering di malang          jual kue kering makassar
jual kue kering medan              jual kue kering samarinda
jual kue kering surabaya           kue kering murah bandung
kue kering murah surabaya          kue kering murah malang
kue kering murah jogja             kue kering murah makassar
kue kering murah jakarta           beli kue kering enak di jakarta
```

Fourteen queries, all refused. Serving these as city landing pages is textbook doorway abuse.
Samarinda is geographically tempting and still refused: no distinct substance, no separate service,
so it would be a templated page with the name swapped.

### 18.10 Competitor and retail brands - refused

```
kue lidah kucing di indomaret      kue lidah kucing holland bakery
kue sagu keju di indomaret         kue sagu keju di alfamart
nastar holland bakery              kastengel holland bakery
nastar vip                         nastar cake
nastar cengkeh
```

### 18.11 Refused: no commercial intent

```
mimpi beli kue kering
oleh oleh balikpapan                oleh oleh balikpapan terdekat
oleh oleh balikpapan apa saja       oleh oleh balikpapan dekat bandara
oleh oleh balikpapan kepiting       oleh oleh balikpapan mantau
oleh oleh balikpapan kekinian       oleh oleh balikpapan di bandara
oleh oleh balikpapan sepinggan      oleh oleh balikpapan murah
```

Note that the original brief and the v1 of this document both proposed an `/oleh-oleh-balikpapan`
page. This appendix is the correction. The intent is amplang, mantau, kepiting and sepinggan, none
of which this business sells.

### 18.12 Summary counts

```
bucket          count   distinct URLs to build
own-first        23     2 (home already exists, plus /delivery-balikpapan)
build-for        41     /hampers, /hampers-lebaran, /hampers-natal, /hampers-imlek,
                        /kue-kering, /kue-kering-kaleng, /kue-lebaran
informational    25     6 panduan pages (the rest fold into those as anchored sections)
do-not-chase     51     0
                                        TOTAL NEW URLS: 13
```

Thirteen new URLs turns 18 pages into 31 and covers roughly 90 of the 119 harvested queries. That
is the whole content plan, and it is smaller than it looks.

---

## 19. Appendix B - Query fan-out maps

For each head query: the sub-queries the engine is likely to generate, and where each is answered.

### 19.1 hampers lebaran balikpapan

```
SUB-QUERY                                        ANSWERED WHERE
harga hampers lebaran di Balikpapan              /hampers-lebaran#harga (price table)
isi hampers lebaran yang bagus apa saja          /hampers-lebaran#isi
kapan harus pesan hampers lebaran                /hampers-lebaran#kapan-pesan
berapa lama kue kering bertahan di dalam hampers /hampers-lebaran#ketahanan
toko hampers lebaran terdekat di Balikpapan      /hampers-lebaran#lokasi plus /delivery
hampers lebaran untuk keluarga atau kerabat      /hampers-lebaran#untuk-siapa
hampers lebaran budget dua ratus ribu            /hampers-lebaran#budget
hampers lebaran bisa dikirim luar kota           /hampers-lebaran#pengiriman
apa itu hampers dan bedanya dengan parcel        /hampers-lebaran#definisi (40-60 word block)
```

### 19.2 kue kering untuk hajatan

```
SUB-QUERY                                        ANSWERED WHERE
kue kering apa yang cocok untuk hajatan          /panduan/kue-kering-untuk-hajatan#pilihan
berapa banyak kue kering untuk hajatan 100 tamu  /panduan/...#jumlah (calculation table)
kue kering hajatan yang tahan lama               /panduan/...#tahan-lama
berapa lama sebelum acara harus pesan            /panduan/...#lead-time
harga kue kering hajatan per toples              /panduan/...#harga
kue kering untuk hantaran lamaran beda atau sama /panduan/...#hantaran
apakah bisa custom isi dan kemasan               /panduan/...#custom
kue kering hajatan bisa dikirim ke venue         /panduan/...#pengiriman
```

### 19.3 kue kering tahan berapa lama

```
SUB-QUERY                                        ANSWERED WHERE
kue kering tahan berapa lama di suhu ruang       /panduan/kue-kering-tahan-berapa-lama#suhu-ruang
kue kering tahan berapa lama di kulkas           /panduan/...#kulkas
kue kering tahan berapa lama di toples           /panduan/...#toples
kue kering tahan berapa lama tanpa pengawet      /panduan/...#tanpa-pengawet
kenapa kue kering bisa berjamur                  /panduan/cara-menyimpan-kue-kering#jamur
apa yang membuat kue kering cepat melempem       /panduan/cara-menyimpan-kue-kering#melempem
bolehkah kue kering disimpan di freezer          /panduan/...#freezer
berapa lama nastar bertahan                      /panduan/kue-kering-tahan-berapa-lama#nastar
berapa lama putri salju bertahan                 /panduan/...#putri-salju
berapa lama lidah kucing bertahan                /panduan/...#lidah-kucing
berapa lama sagu keju bertahan                   /panduan/...#sagu-keju
apakah aman dikirim luar kota                    /panduan/...#pengiriman
```

### 19.4 hampers balikpapan

```
SUB-QUERY                                        ANSWERED WHERE
toko hampers terdekat di Balikpapan              /hampers#lokasi plus /delivery-balikpapan
harga hampers di Balikpapan mulai berapa         /hampers#harga
hampers untuk klien kantor                       /hampers#korporat
hampers bisa custom isi                          /hampers#custom
hampers dikirim hari yang sama                   /hampers#pengiriman
apa isi hampers yang paling sering dibeli        /hampers#populer (from FP-Growth data)
hampers untuk Imlek, Natal, Lebaran              /hampers plus the three occasion pages
hampers murah tapi tetap bagus                   /hampers#harga
```

### 19.5 kue kering balikpapan

```
SUB-QUERY                                        ANSWERED WHERE
toko kue kering terdekat di Balikpapan           / plus /delivery-balikpapan
kue kering apa saja yang dijual                  /kue-kering#katalog
harga kue kering per toples                      /kue-kering#harga
kue kering untuk oleh-oleh Balikpapan            do not pursue. Intent mismatch, see 18.11
kue kering yang tahan lama untuk dikirim         /panduan/kue-kering-tahan-berapa-lama
kue kering bisa dipesan online dan dikirim       /delivery-balikpapan
kue kering halal dan tanpa pengawet              README and product copy state tanpa pengawet
                                                 for some items. Confirm with the owner, then
                                                 answer only what is true
kue kering untuk hadiah                         /hampers
```

**Deliverable:** these five maps expanded to at least eight sub-queries each, written into the
report, with a coverage column. Every sub-query marked covered, planned or refused.

---

## 20. Appendix C - Per-page content briefs

One brief per new URL. Each brief is what a writer needs and nothing more.

### Brief template

```
URL
PRIMARY QUERY
SECONDARY QUERIES (from 18.x and 19.x)
SEARCH INTENT one line
AUDIENCE one line
WORD COUNT target
FIRST 150 WORDS the actual opening, answer-first, written out
H2 SECTIONS each with: heading, the 40-60 word answer, and any table or list
SCHEMA TYPES to emit
INTERNAL LINKS out (minimum 3) and in (which pages link here)
IMAGES required, with alt text drafted
CTA
FACTS NEEDED FROM THE OWNER list, or "none"
DO NOT SAY list of claims we cannot support
```

### Brief 1 - /hampers

```
PRIMARY QUERY       hampers balikpapan
SECONDARY           toko hampers balikpapan, jual hampers balikpapan,
                    hampers kue balikpapan, hampers kue kering balikpapan,
                    hampers murah / premium balikpapan
INTENT              commercial, ready to buy or compare
AUDIENCE            individuals and small offices buying gifts in Balikpapan
WORD COUNT          900 to 1,200
FIRST 150 WORDS     Definition block, then price range, then what is inside.
                    "Hampers DapoerDjawa adalah paket kue kering rumahan yang
                    dikemas dalam toples dan dus, dibuat di Balikpapan sejak 2020.
                    Harga mulai Rp45.000 untuk satu toples dan dapat disusun
                    menjadi paket sesuai anggaran. Isi paket dipilih dari dua
                    belas varian kue kering, termasuk nastar, kastengel, putri
                    salju, dan sagu keju. Pemesanan dilakukan melalui website,
                    dengan pengiriman di area Balikpapan dan pengiriman luar kota
                    melalui kurir."
H2 SECTIONS         Apa itu hampers (definition block)
                    Harga hampers DapoerDjawa (price table, computed from variants)
                    Isi hampers (what each tier contains)
                    Hampers untuk kantor dan klien (corporate section)
                    Bisa custom isi dan kemasan? (honest yes or no)
                    Pengiriman (local and out of town)
                    Cara memesan (numbered, HowTo-eligible)
SCHEMA              ItemList, BreadcrumbList, FAQPage (from the question library)
INTERNAL OUT        /hampers-lebaran, /hampers-natal, /hampers-imlek,
                    /kue-kering, /kue-kering-kaleng, /delivery-balikpapan,
                    plus 6 product links
INTERNAL IN         home nav, footer, every product page,
                    /kue-kering-kaleng, /panduan/kue-kering-untuk-hajatan
IMAGES              one hero of a packed hamper, one per tier, one packaging shot
FACTS FROM OWNER    minimum order for corporate, lead time, delivery radius
DO NOT SAY          "hampers termurah", "hampers terlengkap" - unverifiable
```

### Brief 2 - /hampers-lebaran

```
PRIMARY QUERY       hampers lebaran balikpapan
SECONDARY           hampers lebaran 2026 balikpapan, beli kue kering lebaran,
                    jual kue kering lebaran, harga hampers lebaran
INTENT              seasonal commercial, deadline-driven
WORD COUNT          800 to 1,000
FIRST 150 WORDS     Lead with the deadline before anything else. Order-by date,
                    delivery window, then what is in the package.
H2 SECTIONS         Kapan harus pesan untuk Lebaran (the lead fact, first)
                    Harga paket Lebaran
                    Isi paket Lebaran
                    Ketahanan kue kering selama pengiriman
                    Pengiriman luar kota sebelum Lebaran
                    FAQ Lebaran
SCHEMA              BreadcrumbList, FAQPage, ItemList, HowTo for the ordering steps
INTERNAL OUT        /hampers, /kue-lebaran, /kue-kering-kaleng, products, /delivery
FACTS FROM OWNER    the real order-by date, the real cutoff, whether demand caps
DO NOT SAY          any specific date that has not been confirmed
```

Briefs 3 through 13 follow the same shape for: `/hampers-natal`, `/hampers-imlek`, `/custom-order`
(gated on the 3.4 confirmation), `/delivery-balikpapan`, `/kue-kering`, `/kue-kering-kaleng`,
`/kue-lebaran`, and the six panduan pages. Write each one before writing the page. A page written
without a brief is the thing that produces templated content.

---

## 21. Appendix D - Ready-to-paste implementations

These are starting points. Read `node_modules/next/dist/docs/` first, per 1.8, and adjust to this
framework version. Do not paste blind.

### D1 - frontend/app/robots.ts

```ts
import { MetadataRoute } from 'next';
import { STORE_DOMAIN } from '@/lib/store-defaults';

const AI_RETRIEVAL_BOTS = [
  'OAI-SearchBot',
  'ChatGPT-User',
  'PerplexityBot',
  'Perplexity-User',
  'Claude-SearchBot',
  'Claude-User',
  'DuckAssistBot',
];

const SEARCH_BOTS = ['Googlebot', 'Bingbot', 'Applebot', 'Googlebot-Image'];

export default function robots(): MetadataRoute.Robots {
  return {
    rules: [
      {
        userAgent: '*',
        allow: '/',
        disallow: [
          '/dashboard/',
          '/profile/',
          '/checkout/',
          '/cart/',
          '/orders/',
          '/order-success',
          '/login',
          '/register',
          '/forgot-password',
          '/update-password',
          '/invite',
          '/auth/',
        ],
      },
      { userAgent: SEARCH_BOTS, allow: '/' },
      { userAgent: AI_RETRIEVAL_BOTS, allow: '/' },
    ],
    sitemap: `${STORE_DOMAIN}/sitemap.xml`,
    host: STORE_DOMAIN,
  };
}
```

Training-class crawlers (`GPTBot`, `Google-Extended`, `Applebot-Extended`, `CCBot`) are deliberately
absent from this list. That is a decision for the owner, not a default. Ask, then add or don't.

### D2 - frontend/app/sitemap.ts

```ts
import { MetadataRoute } from 'next';
import { supabaseServer as supabase } from '@/lib/supabase-server';
import { STORE_DOMAIN } from '@/lib/store-defaults';

// Content-change dates, set by hand. Update ONLY when that page's copy changes.
const STATIC_PAGES: Array<{ path: string; lastModified: string }> = [
  { path: '/',                    lastModified: '2026-11-01' },
  { path: '/kue-kering',          lastModified: '2026-11-01' },
  { path: '/kue-kering-kaleng',   lastModified: '2026-11-01' },
  { path: '/hampers',             lastModified: '2026-11-01' },
  { path: '/hampers-lebaran',     lastModified: '2026-11-01' },
  { path: '/hampers-natal',       lastModified: '2026-11-01' },
  { path: '/hampers-imlek',       lastModified: '2026-11-01' },
  { path: '/delivery-balikpapan', lastModified: '2026-11-01' },
  { path: '/faq',                 lastModified: '2026-11-01' },
  { path: '/contact',             lastModified: '2026-11-01' },
  { path: '/terms-conditions',    lastModified: '2026-11-01' },
  { path: '/return-policy',       lastModified: '2026-11-01' },
  { path: '/privacy-policy',      lastModified: '2026-11-01' },
  { path: '/panduan/kue-kering-tahan-berapa-lama',  lastModified: '2026-11-01' },
  { path: '/panduan/cara-menyimpan-kue-kering',     lastModified: '2026-11-01' },
  { path: '/panduan/kue-kering-untuk-hajatan',      lastModified: '2026-11-01' },
  { path: '/panduan/kue-kering-untuk-snack-box',    lastModified: '2026-11-01' },
  { path: '/panduan/kue-kering-khas-kalimantan-timur', lastModified: '2026-11-01' },
];

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const base = STORE_DOMAIN;

  const { data: produk } = await supabase
    .from('produk')
    .select('id, slug, created_at, updated_at, produk_varian(img)');

  const productEntries: MetadataRoute.Sitemap = (produk ?? [])
    .filter((p) => Boolean(p.slug))
    .map((p) => ({
      url: `${base}/product/${p.slug}`,
      lastModified: new Date(p.updated_at ?? p.created_at),
      images: (p.produk_varian ?? [])
        .map((v: { img: string | null }) => v.img)
        .filter((url: string | null): url is string => Boolean(url)),
    }));

  const staticEntries: MetadataRoute.Sitemap = STATIC_PAGES.map((p) => ({
    url: `${base}${p.path}`,
    lastModified: new Date(p.lastModified),
  }));

  return [...staticEntries, ...productEntries];
}
```

Note what is gone: `priority` and `changeFrequency` (Google ignores both), and `new Date()` as the
lastmod (which taught the crawler to ignore the field sitewide). Note what is new: real per-page
dates, and `images` entries per product.

### D3 - frontend/app/opengraph-image.tsx

```tsx
import { ImageResponse } from 'next/og';
import { STORE_NAME, STORE_TAGLINE } from '@/lib/store-defaults';

export const alt = `${STORE_NAME} - kue kering rumahan Balikpapan`;
export const size = { width: 1200, height: 630 };
export const contentType = 'image/png';

export default function Image() {
  return new ImageResponse(
    (
      <div
        style={{
          width: '100%', height: '100%', display: 'flex', flexDirection: 'column',
          justifyContent: 'space-between', background: '#fffbeb', padding: 64,
        }}
      >
        <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
          <div style={{ fontSize: 72, fontWeight: 800, color: '#111111' }}>{STORE_NAME}</div>
          <div style={{ fontSize: 34, color: '#d97706', fontWeight: 600 }}>{STORE_TAGLINE}</div>
        </div>
        <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
          <div style={{ fontSize: 28, color: '#111111' }}>
            Nastar | Kastengel | Putri Salju | Sagu Keju | Lidah Kucing
          </div>
          <div style={{ fontSize: 22, color: '#6b7280' }}>
            Kue kering rumahan, dibuat di Balikpapan sejak 2020
          </div>
        </div>
      </div>
    ),
    size,
  );
}
```

No em dash anywhere in the rendered strings. Check that when you edit.

### D4 - frontend/components/seo/StructuredData.tsx (the @graph)

```tsx
import { STORE_DOMAIN, STORE_NAME } from '@/lib/store-defaults';

export type JsonValue = string | number | boolean | null | JsonValue[] | { [k: string]: JsonValue };

export function JsonLd({ data }: { data: JsonValue }) {
  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: JSON.stringify(data).replace(/</g, '\\u003c') }}
    />
  );
}

export const ORG_ID = `${STORE_DOMAIN}/#organization`;
export const BUSINESS_ID = `${STORE_DOMAIN}/#localbusiness`;
export const SITE_ID = `${STORE_DOMAIN}/#website`;

// Real values only. Omit any key you cannot verify. Never invent geo or hours.
export function buildRootGraph(opts: {
  ownerName: string | null;
  socials: string[];
  telephone: string;
  streetAddress: string;
  locality: string;
  region: string;
  postalCode: string | null;
  geo: { latitude: number; longitude: number } | null;
  openingHours: Array<{ days: string[]; opens: string; closes: string }> | null;
  areaServed: string[];
}) {
  const localBusiness: Record<string, JsonValue> = {
    '@type': 'Bakery',
    '@id': BUSINESS_ID,
    name: STORE_NAME,
    url: STORE_DOMAIN,
    image: `${STORE_DOMAIN}/logo.png`,
    priceRange: 'Rp45.000 - Rp120.000',
    telephone: opts.telephone,
    parentOrganization: { '@id': ORG_ID },
    address: {
      '@type': 'PostalAddress',
      streetAddress: opts.streetAddress,
      addressLocality: opts.locality,
      addressRegion: opts.region,
      addressCountry: 'ID',
      ...(opts.postalCode ? { postalCode: opts.postalCode } : {}),
    },
    areaServed: opts.areaServed.map((name) => ({ '@type': 'City', name })),
  };

  if (opts.geo) {
    localBusiness.geo = { '@type': 'GeoCoordinates', ...opts.geo };
  }
  if (opts.openingHours?.length) {
    localBusiness.openingHoursSpecification = opts.openingHours.map((h) => ({
      '@type': 'OpeningHoursSpecification',
      dayOfWeek: h.days,
      opens: h.opens,
      closes: h.closes,
    }));
  }

  const organization: Record<string, JsonValue> = {
    '@type': 'Organization',
    '@id': ORG_ID,
    name: STORE_NAME,
    url: STORE_DOMAIN,
    logo: { '@type': 'ImageObject', url: `${STORE_DOMAIN}/logo.png` },
    sameAs: opts.socials,
    contactPoint: {
      '@type': 'ContactPoint',
      telephone: opts.telephone,
      contactType: 'customer service',
      availableLanguage: ['id'],
    },
  };
  if (opts.ownerName) {
    organization.founder = { '@type': 'Person', name: opts.ownerName };
  }

  return {
    '@context': 'https://schema.org',
    '@graph': [
      organization,
      localBusiness,
      { '@type': 'WebSite', '@id': SITE_ID, url: STORE_DOMAIN, name: STORE_NAME,
        publisher: { '@id': ORG_ID } },
    ],
  };
}
```

Page-level nodes reference `{ '@id': ORG_ID }` and `{ '@id': BUSINESS_ID }`. They never redefine
them. That is the whole point of the graph.

### D5 - frontend/app/api/indexnow/route.ts

```ts
import { NextRequest, NextResponse } from 'next/server';
import { STORE_DOMAIN } from '@/lib/store-defaults';

export const runtime = 'nodejs';

export async function POST(req: NextRequest) {
  const secret = process.env.INDEXNOW_SECRET;
  const provided = req.headers.get('x-indexnow-secret');
  if (!secret || provided !== secret) {
    return NextResponse.json({ ok: false }, { status: 401 });
  }

  const body = await req.json().catch(() => null);
  const urls: string[] = Array.isArray(body?.urls) ? body.urls : [];
  if (!urls.length) return NextResponse.json({ ok: false, reason: 'no urls' }, { status: 400 });

  const host = new URL(STORE_DOMAIN).host;
  const key = process.env.INDEXNOW_KEY;
  if (!key) return NextResponse.json({ ok: false, reason: 'no key' }, { status: 500 });

  const res = await fetch('https://api.indexnow.org/indexnow', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json; charset=utf-8' },
    body: JSON.stringify({
      host,
      key,
      keyLocation: `${STORE_DOMAIN}/${key}.txt`,
      urlList: urls.slice(0, 10000),
    }),
  });

  return NextResponse.json({ ok: res.ok, status: res.status });
}
```

Plus `frontend/public/<key>.txt` containing exactly the key. Note: this route must never be public
without the secret, or it becomes an open relay for anyone to ping on your behalf.

### D6 - frontend/scripts/seo-check.mjs

```js
#!/usr/bin/env node
// Usage: node scripts/seo-check.mjs https://www.dapoerdjawa.my.id
const BASE = (process.argv[2] || 'https://www.dapoerdjawa.my.id').replace(/\/$/, '');
const fails = [];
const passes = [];
const ok = (m) => passes.push(m);
const bad = (m) => fails.push(m);

async function head(url) {
  try {
    const r = await fetch(url, { method: 'HEAD', redirect: 'manual' });
    return r.status;
  } catch { return 0; }
}
async function get(url) {
  const r = await fetch(url);
  return { status: r.status, text: await r.text(), headers: r.headers };
}

function meta(html, pattern) {
  const m = html.match(pattern);
  return m ? m[1] : null;
}

function extractLd(html) {
  const out = [];
  const re = /<script[^>]+application\/ld\+json[^>]*>([\s\S]*?)<\/script>/g;
  let m;
  while ((m = re.exec(html))) out.push(m[1]);
  return out;
}

function collectAssetUrls(html) {
  const urls = new Set();
  const srcRe = /(?:src|srcset)="([^"]+)"/g;
  let m;
  while ((m = srcRe.exec(html))) {
    for (const part of m[1].split(',')) {
      const u = part.trim().split(/\s+/)[0];
      if (!u) continue;
      if (u.startsWith('data:')) continue;
      if (u.startsWith('/_next/image')) continue; // image optimizer, checked elsewhere
      urls.add(u.startsWith('http') ? u : BASE + (u.startsWith('/') ? u : '/' + u));
    }
  }
  return [...urls];
}

(async () => {
  // robots.txt
  const robots = await get(`${BASE}/robots.txt`);
  robots.status === 200 ? ok('robots.txt 200') : bad(`robots.txt ${robots.status}`);
  /Sitemap:/i.test(robots.text) ? ok('robots has Sitemap line') : bad('robots missing Sitemap');

  // sitemap
  const sm = await get(`${BASE}/sitemap.xml`);
  sm.status === 200 ? ok('sitemap 200') : bad(`sitemap ${sm.status}`);
  const locs = [...sm.text.matchAll(/<loc>([^<]+)<\/loc>/g)].map((m) => m[1]);
  locs.length ? ok(`sitemap has ${locs.length} urls`) : bad('sitemap has no urls');
  for (const loc of locs) {
    const s = await head(loc);
    if (s !== 200) bad(`sitemap url ${loc} -> ${s}`);
  }
  if (!fails.some((f) => f.startsWith('sitemap url'))) ok('all sitemap urls 200');

  // home
  const home = await get(`${BASE}/`);
  const hTitle = meta(home.text, /<title[^>]*>([^<]*)<\/title>/i);
  const hDesc = meta(home.text, /<meta name="description" content="([^"]*)"/i);
  const hCanon = meta(home.text, /<link rel="canonical" href="([^"]+)"/i);
  const hOg = meta(home.text, /<meta property="og:title" content="([^"]*)"/i);
  hTitle ? ok('home title') : bad('home missing title');
  hDesc ? ok('home description') : bad('home missing description');
  hCanon ? ok('home canonical') : bad('home missing canonical');
  hOg ? ok('home og:title') : bad('home missing og:title');

  // dead references
  for (const dead of ['/og-image.png', '/placeholder.png']) {
    home.text.includes(dead) ? bad(`home still references missing ${dead}`) : ok(`no ref to ${dead}`);
  }

  // broken images
  const assets = collectAssetUrls(home.text);
  let broken = 0;
  for (const u of assets) { if ((await head(u)) !== 200) { broken++; bad(`asset 404: ${u}`); } }
  if (!broken && assets.length) ok(`all ${assets.length} home assets 200`);

  // noindex pages
  for (const p of ['/dashboard', '/cart']) {
    const r = await get(`${BASE}${p}`);
    /name="robots"[^>]*content="[^"]*noindex/i.test(r.text) || r.headers.get('x-robots-tag')?.includes('noindex')
      ? ok(`${p} noindex`)
      : bad(`${p} missing noindex`);
  }

  // json-ld parses
  const lds = extractLd(home.text);
  lds.length ? ok(`${lds.length} json-ld block(s) on home`) : bad('no json-ld on home');
  for (const [i, l] of lds.entries()) {
    try { JSON.parse(l); } catch { bad(`json-ld block ${i} does not parse`); }
  }

  // product page
  const firstProduct = locs.find((l) => l.includes('/product/'));
  if (firstProduct) {
    const p = await get(firstProduct);
    meta(p.text, /<title[^>]*>([^<]*)<\/title>/i) ? ok('product title') : bad('product missing title');
    meta(p.text, /<link rel="canonical" href="([^"]+)"/i) ? ok('product canonical') : bad('product missing canonical');
    /"@type"\s*:\s*"Product"/.test(p.text) ? ok('product schema present') : bad('product schema missing');
    /"@type"\s*:\s*"(AggregateOffer|Offer)"/.test(p.text) ? ok('offer schema present') : bad('offer schema missing');
  } else bad('no product url in sitemap');

  console.log('\nPASS');
  for (const p of passes) console.log('  + ' + p);
  if (fails.length) {
    console.log('\nFAIL');
    for (const f of fails) console.log('  - ' + f);
    process.exit(1);
  }
  console.log('\nAll checks passed.');
})();
```

### D7 - frontend/lib/questions.ts (skeleton)

```ts
export type QuestionSource = 'harvest' | 'fanout' | 'interview';

export interface SiteQuestion {
  id: string;
  question: string;
  answer: string;          // 40 to 80 words, plain text, no markup
  source: QuestionSource;
  routes: string[];        // where it renders
  inFaqSchema: boolean;
  gbpSeed: boolean;        // also seed it in Google Business Profile Q&A
}

export const QUESTIONS: SiteQuestion[] = [
  {
    id: 'tahan-berapa-lama-suhu-ruang',
    question: 'Berapa lama kue kering DapoerDjawa bertahan di suhu ruang?',
    answer:
      'Nastar Classic bertahan tiga sampai empat minggu di suhu ruang dalam toples tertutup. ' +
      'Kue kering lain memiliki ketahanan serupa karena dipanggang hingga kering sempurna. ' +
      'Simpan jauh dari sinar matahari langsung dan pastikan tutup toples selalu rapat.',
    source: 'harvest',
    routes: ['/panduan/kue-kering-tahan-berapa-lama', '/faq'],
    inFaqSchema: true,
    gbpSeed: true,
  },
  // ... one entry per question collected. This is the single source for four surfaces.
];
```

The three surfaces that read this file: the FAQ UI component, the FAQPage JSON-LD (A4.3), and the
Google Business Profile Q&A seed (7.1). Nothing else defines a question or an answer.

### D8 - frontend/public/llms.txt

```
# DapoerDjawa

> Toko kue kering rumahan di Balikpapan, Kalimantan Timur, Indonesia.
> Berdiri sejak 2020. Dua belas varian kue kering, dua ukuran (300gr dan 500gr).

## Katalog
- [Semua kue kering](https://www.dapoerdjawa.my.id/kue-kering): dua belas varian, harga dari Rp45.000
- [Kue kering kaleng](https://www.dapoerdjawa.my.id/kue-kering-kaleng): kemasan kaleng untuk hadiah

## Hampers
- [Hampers](https://www.dapoerdjawa.my.id/hampers): paket kue kering, mulai Rp45.000
- [Hampers Lebaran](https://www.dapoerdjawa.my.id/hampers-lebaran)
- [Hampers Natal](https://www.dapoerdjawa.my.id/hampers-natal)
- [Hampers Imlek](https://www.dapoerdjawa.my.id/hampers-imlek)

## Panduan
- [Berapa lama kue kering bertahan](https://www.dapoerdjawa.my.id/panduan/kue-kering-tahan-berapa-lama)
- [Cara menyimpan kue kering](https://www.dapoerdjawa.my.id/panduan/cara-menyimpan-kue-kering)
- [Kue kering untuk hajatan](https://www.dapoerdjawa.my.id/panduan/kue-kering-untuk-hajatan)
- [Kue kering untuk snack box](https://www.dapoerdjawa.my.id/panduan/kue-kering-untuk-snack-box)
- [Kue kering khas Kalimantan Timur](https://www.dapoerdjawa.my.id/panduan/kue-kering-khas-kalimantan-timur)

## Informasi
- [Pengiriman di Balikpapan](https://www.dapoerdjawa.my.id/delivery-balikpapan)
- [FAQ](https://www.dapoerdjawa.my.id/faq)
- [Kontak](https://www.dapoerdjawa.my.id/contact)
```

Built from the same data as the sitemap, not hand-maintained. If you hand-maintain it, it will go
stale, which is worse than not having it.

### D9 - .github/workflows/ci.yml addition

```yaml
  seo:
    name: SEO regression
    runs-on: ubuntu-latest
    needs: [frontend]
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 22
          cache: npm
          cache-dependency-path: frontend/package-lock.json
      - run: npm ci
        working-directory: frontend
      - run: node scripts/seo-check.mjs https://www.dapoerdjawa.my.id
        working-directory: frontend
```

This runs against production on every push to main. If it fails, production is broken.

---

## 22. Appendix E - The AI visibility prompt library

Forty prompts, Indonesian, grouped by intent. Run the same list every month, against the same
engines, in the same order. Do not add or remove prompts mid-cycle or the month-over-month numbers
stop being comparable.

### E.1 Discovery - "where do I buy"

```
tempat jual kue kering enak di Balikpapan
toko kue kering terdekat di Balikpapan
rekomendasi toko kue kering di Balikpapan
di mana beli kue kering untuk oleh-oleh di Balikpapan
toko kue rumahan yang bagus di Balikpapan
```

### E.2 Gift and hampers

```
toko hampers kue kering di Balikpapan
rekomendasi hampers lebaran Balikpapan
hampers untuk klien kantor di Balikpapan
hampers kue kering yang bisa dikirim luar kota
hampers murah tapi bagus di Balikpapan
```

### E.3 Occasion

```
kue kering untuk hajatan di Balikpapan
sumber kue kering untuk pernikahan Balikpapan
kue kering untuk hantaran lamaran
kue kering untuk snack box acara kantor
kue kering untuk suguhan tamu lebaran
```

### E.4 Product and comparison

```
bedanya nastar dan kastengel apa
kue kering mana yang paling tahan lama
kue kering 300 gram atau 500 gram lebih worth it
kue kering tanpa pengawet aman berapa lama
kue kering mana yang cocok untuk anak
```

### E.5 Informational

```
berapa lama kue kering bertahan tanpa pengawet
cara menyimpan kue kering supaya tidak melempem
kenapa kue kering cepat berjamur
apakah kue kering boleh disimpan di kulkas
berapa lama kue nastar bisa disimpan
```

### E.6 Brand-specific

```
apa itu DapoerDjawa
DapoerDjawa Balikpapan kue kering
apakah DapoerDjawa bisa kirim luar kota
berapa harga kue kering DapoerDjawa
apakah DapoerDjawa punya hampers
```

### E.7 Competitor and category comparison

```
toko kue kering terbaik di Balikpapan
kue kering Balikpapan yang paling enak
perbandingan toko kue kering di Balikpapan
kue kering rumahan vs pabrik mana yang lebih baik
```

### E.8 Seasonal, rotate by month

```
hampers lebaran Balikpapan 2027
kue kering natal Balikpapan
kue kering imlek Balikpapan
kue kering tahun baru untuk keluarga
```

### E.9 Regional

```
kue kering khas Kalimantan Timur apa saja
oleh-oleh khas Balikpapan yang bisa dikirim
kue kering Balikpapan untuk dikirim ke luar pulau
```

### E.10 The record sheet

```
date | engine | prompt id | brand mentioned | position | sources cited | competitors | exact quote
```

One row per prompt per engine per month. Forty prompts, five engines, one sitting. Roughly a
two-hour job, once a month.

---

## 23. Appendix F - Measurement sheets

### F.1 Thirty-day baseline sheet (fill this in week one)

```
METRIC                                  BASELINE   DAY 30   DAY 60   DAY 90
Google Search Console
  impressions
  clicks
  average position
  indexed pages
  sitemap submitted yes/no
  manual actions: none / list
Analytics
  sessions
  organic sessions
  referral sessions from AI surfaces
  add_to_cart events
  begin_checkout events
  purchase events
Google Business Profile
  profile completeness %
  calls
  direction requests
  website clicks
  messages
  reviews count / average rating
  photo count
AI visibility
  prompts where brand appears / 40
  share of voice %
  engines with zero presence
Crawler access
  AI crawler hits in last 30 days
  verified Googlebot hits
Technical
  Core Web Vitals LCP / INP / CLS, mobile
  first-load JS gzipped, /
  first-load JS gzipped, product
  broken internal links
  seo-check pass/fail
```

### F.2 Seasonal calendar sheet

```
MONTH     OCCASION              PREP DEADLINE    PAGE LIVE BY     CONTENT REFRESH
Jan       Imlek                Dec 15           Dec 1            hampers-imlek
Mar-Apr   Ramadan + Lebaran    Feb 15           Feb 1            hampers-lebaran,
                                                                 kue-lebaran
Jun-Jul   school holidays      May 15           May 1            kue-kering-untuk-snack-box
Dec       Natal + New Year     Nov 10           Nov 1            hampers-natal
Year round hajatan / weddings  none             already live     kue-kering-untuk-hajatan
```

Seasonal pages get their `dateModified` updated and their dates and deadlines verified at the prep
deadline, not before. A page with last year's Lebaran date on it is a visible staleness signal.

### F.3 The monthly one-pager

```
Month:                    Prepared by:
Sessions / impressions / clicks:
Average position for the 5.1 cluster:
Average position for the 5.2 cluster:
GBP calls / directions / reviews:
AI share of voice:        (mention count / 40 prompts) across N engines
Prompts newly won:
Prompts newly lost:
Pages shipped:
Pages planned but blocked, and why:
seo-check status:
Decisions needed from the owner:
```

---

## 24. Appendix G - Ninety-day schedule

Assumes one person part-time. Adjust the durations, keep the order.

```
WEEK 1
  GSC + Bing verification artefacts prepared, owner clicks, sitemap submitted
  Cloudflare Web Analytics beacon live
  Baseline sheet F.1 started
  git branch seo/overhaul, .seo-baseline/ captured and gitignored

WEEK 2
  Fix og-image and placeholder 404s
  AI crawler rules in robots.ts, Cloudflare AI crawl control checked, bot analytics on
  Questions file started from the 5.3 harvest
  GBP audit: what exists, what is missing, what is wrong

WEEK 3
  Query fan-out maps for the five head queries (Appendix B)
  Keyword to URL map finalised (Appendix A)
  Per-page briefs written for the first four pages
  GBP: primary category, attributes, hours, products, photos uploaded

WEEK 4
  Honest sitemap with real lastmod and image entries
  Slug migration written and applied
  Slug route live, UUID route 308s
  Internal link generators updated

WEEK 5
  Single @graph JSON-LD at root, validated
  Product Offer array + per-variant availability
  FAQPage from the questions file
  Breadcrumbs on legal + product routes

WEEK 6
  Prerender the catalogue
  Metadata fix per U1, pushed through
  Twelve authored meta descriptions
  Title hygiene check across all routes

WEEK 7
  Panduan page 1: kue kering tahan berapa lama
  Panduan page 2: cara menyimpan kue kering
  Both through the AEO checklist (Appendix L)

WEEK 8
  Panduan page 3: kue kering untuk hajatan
  Panduan page 4: kue kering untuk snack box
  /delivery-balikpapan shipped

WEEK 9
  /hampers shipped
  /kue-kering shipped
  /kue-kering-kaleng shipped

WEEK 10
  /hampers-lebaran, /hampers-natal, /hampers-imlek shipped
  Internal linking pass: nav, footer, product cross-links

WEEK 11
  IndexNow route + key file
  Retry/redirect hygiene, poweredByHeader off
  Pair files and og:type fixes
  llms.txt from the sitemap source

WEEK 12
  Performance pass: LCP, sizes, blur, bundle measurement
  seo-check.mjs written, run against production, wired into CI
  Track F outreach list written, first ten contacts made

WEEK 13
  First monthly AI visibility run, all 40 prompts, all engines
  First monthly one-pager (F.3)
  Retrospective: what moved, what did not, what gets dropped
```

---

## 25. Appendix H - Google Business Profile field sheet

Fill this in with the owner, then enter it. Every value must be true.

```
FIELD                     VALUE TO ENTER                    SOURCE OF TRUTH
Business name             DapoerDjawa                       Business registration
  NOT                   "DapoerDjawa Kue Kering Balikpapan"  guideline violation, suspension risk
Primary category          [verify exact current name in UI]
Secondary categories      [only accurate ones]
Address                   Perum BDS 2, [full address], Balikpapan,
                          Kalimantan Timur [postal code]
  Must match            website schema, footer, every directory, character for character
Service area              [districts actually served]
Hours                     [real hours]
  Special hours           Lebaran, Imlek, Natal closures, entered in advance
Phone                     [one number, identical everywhere]
Website                   https://www.dapoerdjawa.my.id
  NOT                   any URL with a query string, a tracker, or a trailing slash
Products                  all 12, each with real price and a real photo
Services                  pengiriman, hampers, pesanan acara, only if offered
Attributes                Halal (only if certified), delivery, online orders,
                          takeaway, family-owned. Wrong attribute is worse than none.
Opening date              2020
Photos, minimum           1 exterior with signage, 1 interior, 1 team, 1 packaging,
                          one per product, 1 per hamper tier. Minimum 20.
Photos, cadence           2 to 4 new per month, geotagged by being taken on location
Videos                    2 to 4 short clips, product and process
Q&A seed                  every question in the questions file where gbpSeed is true,
                          answered in the owner's voice, then left open for public questions
Posts cadence             one per week, tied to the seasonal calendar in F.2
Reviews                   ask every completed customer, one time, via a template (Appendix I).
                          Never buy, never incentivise, never gate.
Messages                  enabled, with a stated response window
```

---

## 26. Appendix I - Review request templates

Compliant. No incentive, no gate, no script pressure, sent once, after the order is delivered and
the customer has had time to taste the product.

### I.1 WhatsApp, first request, Indonesian

```
Halo [Nama],

Terima kasih sudah memesan kue kering dari DapoerDjawa. Semoga cocok untuk
keluarga di rumah.

Apabila berkenan, ulasan Anda sangat membantu usaha rumahan kami supaya lebih
mudah ditemukan orang lain di Balikpapan. Ini tautannya:

[tautan ulasan Google]

Kejujuran lebih penting daripada nilai bagus. Apabila ada yang perlu diperbaiki,
balas saja pesan ini dan kami akan tindak lanjuti.

Terima kasih.
DapoerDjawa
```

Rules that make this compliant:
- No discount, no gift, no entry into anything, in exchange for a review.
- No asking for a specific rating.
- No filtering customers by expected sentiment before asking.
- Sent once. A single follow-up after two weeks is acceptable. A third is harassment.
- Negative reviews get a reply, never a removal request unless they violate platform policy.

### I.2 Reply to a negative review, Indonesian

```
Terima kasih atas masukannya, [Nama]. Kami minta maaf pengalaman ini tidak
sesuai harapan. Apabila berkenan, mohon hubungi kami di [nomor] supaya kami
bisa memahami kejadiannya dan memperbaikinya. Masukan ini kami pakai untuk
memperbaiki proses di dapur.

DapoerDjawa
```

Never argue publicly. Never imply the reviewer is lying. Never offer compensation in the public
reply, because that is a visible incentive.

---

## 27. Appendix J - Off-site outreach templates

Track F. Every one of these is a real approach, not a link request. Ask for nothing in the first
message.

### J.1 Local food coverage

```
Subject: Informasi untuk liputan kuliner Balikpapan

Halo [Nama],

Saya [Nama], pengelola DapoerDjawa, usaha kue kering rumahan di Perum BDS 2
Balikpapan yang berjalan sejak 2020.

Saya membaca [artikel spesifik] tentang kuliner Balikpapan dan melihat belum ada
bagian tentang kue kering rumahan. Apabila berguna untuk pembaca, saya bisa
menyediakan informasi tentang cara produksi kue kering rumahan, perbedaan
nastar dan kastengel, atau bagaimana produk rumahan bertahan selama pengiriman.
Datanya bisa saya siapkan tanpa biaya.

Tidak ada permintaan apa pun terkait tautan atau publikasi. Apabila tidak
relevan, tidak masalah.

Terima kasih.
```

### J.2 Community answer, Reddit or Kaskus or a Facebook group

```
[Nama Akun]

Kalau di Balikpapan, kue kering rumahan yang saya tahu ada DapoerDjawa di
Perum BDS 2. Saya pernah coba nastar dan kastengelnya. Kisaran harganya
Rp45.000 sampai Rp120.000 tergantung ukuran, dan mereka bisa kirim luar kota.

Kalau untuk hajatan, yang perlu diperhatikan ketahanannya. Kue kering tanpa
pengawet biasanya bertahan tiga sampai empat minggu di toples tertutup,
jadi pesan dekat dengan tanggal acara lebih aman.
```

Rules: disclose that you are connected to the business, or do not post. Answer the actual question
before mentioning the business. Contribute more often than you promote. A community account that
only promotes gets banned and deserves it.

### J.3 Supplier or partner mention

```
Halo [Nama],

Saya [Nama] dari DapoerDjawa. Kami memakai [bahan] dari [toko] untuk produksi
kue kering dan selama ini hasilnya konsisten. Apabila berkenan, saya bisa
menuliskan pengalaman kami untuk pelanggan lain di halaman [tempat yang masuk
akal], atau Anda bisa memakai informasi kami sebagai studi kasus.

Silakan diabaikan apabila tidak sesuai dengan rencana Anda.
```

### J.4 The target list to build

```
Ten named real-world targets, minimum. Each with: name, why relevant, the specific
angle, the approach, the contact route, status, date contacted, outcome.
```

Candidates to research and list: Balikpapan food blogs and city portals, local Instagram food
accounts, Balikpapan TV and Jawapos local desks, the city tourism pages, local marketplace storefront
review surfaces, YouTube channels reviewing Indonesian kue kering, Kaskus and Reddit Indonesian food
threads, wedding and event vendor communities in Balikpapan, corporate gifting buyers, and nearby
cafes or offices that might stock or resell.

---

## 28. Appendix K - Verification command cookbook

Every check in one place. Copy, paste, read, record.

```bash
# --- Crawl and index ---
curl -sS  https://www.dapoerdjawa.my.id/robots.txt
curl -sS  https://www.dapoerdjawa.my.id/sitemap.xml | head -60
curl -sS  https://www.dapoerdjawa.my.id/sitemap.xml | grep -c "<loc>"
curl -sS -o /dev/null -w "%{http_code}\n" https://www.dapoerdjawa.my.id/nonexistent-abc

# --- Redirect chain and hop count ---
curl -sS -o /dev/null -L -w "%{url_effective} %{http_code} hops=%{num_redirects}\n" \
  http://dapoerdjawa.my.id/
curl -sS -I https://dapoerdjawa.vercel.app/ | grep -i "^location"

# --- Head metadata per route ---
for u in / /kue-kering /hampers /faq /contact /delivery-balikpapan; do
  printf "\n== %s\n" "$u"
  curl -sS "https://www.dapoerdjawa.my.id$u" \
    | tr '>' '>\n' \
    | grep -iE "<title|name=\"description\"|rel=\"canonical\"|name=\"robots\"|property=\"og:|name=\"twitter:" \
    | head -12
done

# --- Every JSON-LD block on a page, pretty printed ---
curl -sS https://www.dapoerdjawa.my.id/ \
  | grep -o '<script type="application/ld+json">[^<]*</script>' \
  | sed 's/<[^>]*>//g' | python -m json.tool

# --- JSON-LD block count ---
curl -sS https://www.dapoerdjawa.my.id/ | grep -c 'application/ld+json'

# --- Asset 404 audit (the check that caught og-image) ---
curl -sS https://www.dapoerdjawa.my.id/ \
  | grep -oE '(src|srcset)="[^"]+"' \
  | grep -oE 'https?://[^" ]+|/[^" ,]+' \
  | sort -u \
  | while read -r u; do
      case "$u" in data:*) continue;; esac
      code=$(curl -sS -o /dev/null -w "%{http_code}" "https://www.dapoerdjawa.my.id$u" 2>/dev/null || echo ERR)
      printf "%s %s\n" "$code" "$u"
    done | sort | uniq -c | sort -rn | head -40

# --- Response headers ---
curl -sS -I https://www.dapoerdjawa.my.id/ | head -30

# --- Cache and prerender state ---
curl -sS -I https://www.dapoerdjawa.my.id/ | grep -iE "cache-control|x-vercel-cache|x-nextjs-prerender"

# --- noindex verification ---
for u in /dashboard /cart /checkout /orders /profile; do
  printf "%-14s " "$u"
  curl -sS "https://www.dapoerdjawa.my.id$u" | grep -oE 'name="robots" content="[^"]*"' || echo "NO ROBOTS META"
done

# --- Slug redirect verification ---
curl -sS -I "https://www.dapoerdjawa.my.id/product/bf81a506-1894-4bfe-87bd-ba947059cbe3" \
  | grep -iE "^HTTP|^location"

# --- Autocomplete harvest (rerun to refresh demand shape) ---
for q in "kue kering balikpapan" "hampers balikpapan" "kue kering untuk hajatan" \
         "kue kering tahan berapa lama"; do
  enc=$(printf '%s' "$q" | sed 's/ /+/g')
  printf "\n### %s\n" "$q"
  curl -sS "http://suggestqueries.google.com/complete/search?client=firefox&hl=id&gl=id&q=$enc"
done
```

Things `curl` cannot prove, and where to check them instead:

```
Open Graph correctness      Facebook Sharing Debugger, X Card Validator
Rich results                Google Rich Results Test, Schema Markup Validator
What Googlebot actually saw  Search Console URL Inspection
Field Core Web Vitals        PageSpeed Insights field tab, or CrUX
Whether AI engines cite you  the monthly prompt run (22)
Whether crawlers were blocked  Cloudflare AI crawl control dashboard
Marketplace facts            manually, by reading the storefront
```

---

## 29. Appendix L - Page acceptance checklist

Run this before any page is called done. Twenty gates. All of them, every page.

```
[ ]  1  Returns 200. Verified by curl.
[ ]  2  Unique <title>, under 60 characters, primary keyword first, brand last.
[ ]  3  Authored meta description, 120 to 160 characters, not truncated mid-word.
[ ]  4  Canonical present and self-referential.
[ ]  5  Open Graph image resolves 200 and is correct in the platform validator.
[ ]  6  Exactly one <h1>, and it is the page's actual subject.
[ ]  7  First 200 words answer the page's question. Printed and read out loud.
[ ]  8  Every answer present in the no-JS curl output. Not one inside a tab or an image.
[ ]  9  Every section has a question-shaped heading and a 40 to 80 word answer.
[ ] 10  Atomic facts: no sentence carries more than one verifiable claim.
[ ] 11  At least one table, or one numbered process, or one comparison.
[ ] 12  JSON-LD validates in the Rich Results Test with zero errors.
[ ] 13  Appears in sitemap.xml with a real lastmod.
[ ] 14  At least 3 internal links out, and at least 1 internal link in.
[ ] 15  Every image has real alt text, is 1:1 or the intended ratio, and is under 200KB.
[ ] 16  Every claim is checkable. Nothing invented, nothing rounded up, nothing hedged into meaninglessness.
[ ] 17  No em dash, no en dash, no semicolon inside a table cell.
[ ] 18  Formal Indonesian, no "kalau", no "feeling", no "di mana-mana".
[ ] 19  Mobile check: readable at 360px with no horizontal scroll.
[ ] 20  seo-check.mjs passes with this page included.
```

---

## 30. Appendix M - Image and media spec sheet

```
CONTENT IMAGES
Format          WebP or AVIF served by next/image, JPEG fallback
Product photo   1:1 square, 1024x1024 source, under 200KB after optimization
Hero banner     3:1 mobile / 10:3 tablet / 7:2 desktop, per the existing carousel ratios
Alt text        Descriptive Indonesian, names the product and the occasion where true
                Good: "Nastar Classic dalam toples 500 gram dengan taburan keju"
                Bad:  "kue kering", "produk", "gambar1"

OG IMAGES
Generated       /opengraph-image.tsx via ImageResponse, 1200x630
Product OG      per-product generated image, 1200x630, product name + price
Never declare   1200x630 for an asset that is not 1200x630

LOADING
LCP element     the active hero slide: fetchPriority="high", loading="eager"
Below fold      loading="lazy"
sizes prop      accurate on every <Image>. Wrong sizes is a silent bandwidth tax.
Blur            placeholder="blur" with a real blurDataURL on hero and gallery
Max src width   cap at w=1920. w=3840 for a 1600px slot is wasted bytes.

SITEMAP IMAGE ENTRIES
Every product URL carries its variant images. Regenerate with the sitemap, not by hand.

STORAGE
Supabase storage, public bucket, stable URLs. Never a signed, expiring URL in schema
or in a sitemap, because it will 403 for the crawler within hours.

VIDEO
MP4 or WebM, under 3MB, poster image set, no autoplay with sound.
```

---

## 31. Appendix N - Accessibility and crawler-visibility overlap

These serve both users and extraction pipelines, which is why they are worth doing together.

```
[ ]  Every image has meaningful alt text
[ ]  Single <h1>, sequential heading order, no skipped levels
[ ]  Colour contrast at least 4.5:1 on body text
[ ]  Focus visible on every interactive element
[ ]  Skip-to-content link works (already present in layout.tsx)
[ ]  All nav and footer links are real <a href>, not JS-only click handlers
[ ]  Accordions and tabs render their content in the HTML when collapsed, or the
     content is duplicated into a visible section
[ ]  No text baked into images
[ ]  Form labels are real <label> elements
[ ]  ARIA labels on icon-only buttons (the existing Navbar does this correctly)
[ ]  Page works with JavaScript disabled for all content that matters to a crawler
```

That last one is the overlap: a page that breaks without JS is both an accessibility failure and an
extraction failure.

---

## 32. Appendix O - Risk register

```
RISK                              LIKELIHOOD  IMPACT  MITIGATION
Google manual action              Low         High    Follow section 15. Monitor GSC weekly.
Silent suppression                Low         High    Keep content thematically coherent. Never
                                                     repurpose the domain. Watch for the pattern
                                                     of "impressions flat at zero for 60 days".
GBP suspension                    Low         High    Compliant review flow (Appendix I). No
                                                     keyword-stuffed name. No fake listings.
Aggregator carries wrong facts    Medium      Medium  E3 audit, quarterly recheck.
Content goes stale                 High        Medium  F.2 seasonal calendar. dateModified honesty.
Slug migration breaks links       Medium      High    Keep the UUID route as a 308. Test with
                                                     curl before and after. Never delete the old
                                                     route in the same deploy.
CSP blocks a new analytics tag    High        Low     CSP is already known to allow Cloudflare.
                                                     Adding GA4 requires a CSP edit. Test it.
seo-check fails in CI             Medium      Low     That is the point. Fix the regression.
Owner data never arrives          High        Medium  Gates that need it are named. Do not invent
                                                     values to unblock yourself.
Scope creep into blackhat         Low         High    Section 15. Read it before improvising.
```

### O.1 Rollback plan

```
BEFORE ANY DEPLOY
  git tag pre-seo-YYYYMMDD
  capture .seo-baseline/
  confirm the previous deploy is still serving

IF A DEPLOY BREAKS SEO
  git revert <sha> and push. Vercel redeploys in about a minute.
  Confirm with the Appendix K checks.
  Do not debug forward on production.

IF A SLUG MIGRATION GOES WRONG
  The UUID route must still resolve. Verify it before announcing the change.
  If redirects loop, delete the redirect, restore the UUID route, then diagnose.

IF A PENALTY APPEARS
  Appendix P.
```

---

## 33. Appendix P - Penalty response runbook

If Search Console reports a manual action, or if impressions collapse:

```
STEP 1  Confirm it is real. Search Console > Security and Manual Actions.
        Check for the notification. Screenshot it. Record the date and the scope.

STEP 2  Identify the category. Google names it. Map it to section 15 and work out
        which change or which imported pattern caused it.

STEP 3  Stop the bleeding. Revert the offending change. Do not add more.

STEP 4  Audit for the pattern the penalty names. If it is doorway abuse, list every
        page matching the templated pattern. If it is link spam, export the backlink
        profile and identify the unnatural cluster.

STEP 5  Fix and document. For each affected URL: either rewrite it into something
        genuinely distinct, or remove it and 410 it. Record what changed, when, why.

STEP 6  Request reconsideration. Be factual. List what was wrong, what was done,
        what date each fix shipped. No arguing, no implying the reviewer erred.

STEP 7  Wait. Reconsideration is not immediate. Do not resubmit repeatedly.

STEP 8  If there is no notification and impressions are simply flat: that is the
        silent-suppression shape. Do not assume a penalty. Work the checklist -
        is the sitemap submitted, has the site been crawled, are the pages
        genuinely competitive for the query. Silence is usually "not yet", not
        "punished".
```

The distinction in step 8 is the one that saves the most wasted effort. Most "we got penalised" is
"we never ranked in the first place, for a query we were never a candidate for."

---

## 34. Appendix Q - Glossary

Useful when handing this to someone else.

```
AEO      Answer engine optimisation. Structuring content so an answer engine can
         extract and quote it. Format discipline.
AIO      AI optimisation. Crawler access, parseability, structured data, bot
         management. Infrastructure discipline.
GEO      Generative engine optimisation. Off-site corroboration and measurement of
         presence inside generated answers. Distribution discipline.
LLMO     Large language model optimisation. Used interchangeably with GEO by some
         vendors; not a distinct practice.
Query    One user prompt fanned out into many background sub-queries before an answer
fan-out  is generated. Google's patent calls it query variant generation.
Atomic   One verifiable claim per sentence, so an extraction pipeline can lift it
fact     cleanly.
Passage  The unit AI engines retrieve and cite. Not the page.
Share of Brand mentions divided by total category mentions across a fixed prompt set.
voice    Cross-engine: the same prompts usually cite different sources per engine.
SERP     Search engine results page.
GBP      Google Business Profile.
NAP      Name, address, phone. Must match character for character everywhere.
ISR      Incremental static regeneration. This site uses revalidate = 300.
JSON-LD  The structured-data format this site uses. Emitted in a script tag.
@graph   A single JSON-LD block holding all nodes, cross-referenced by @id.
@id      A stable identifier for a node, so other nodes can reference rather than
         redefine it.
Doorway  Templated pages targeting regions or cities that funnel to one page. Named
abuse    in Google's spam policy. The single most likely way a well-meaning content
         plan creates a violation.
Parasite Publishing on a trusted host to rank off its authority. Legal when the
SEO      content genuinely belongs there; a violation when it is paid placement
         dressed as editorial.
llms.txt A proposed file listing a site's most citable content for LLMs. Measured as
         near-useless. Harmless but not a tactic.
```

---

## 35. Appendix R - Owner onboarding sheet

What Ibu needs to read, in Indonesian, when handing over. Short. No jargon.

```
APA YANG BERUBAH

Website DapoerDjawa sekarang punya halaman baru dan data yang lebih lengkap,
supaya lebih mudah ditemukan di Google dan di aplikasi AI seperti ChatGPT.
Tidak ada yang perlu Ibu ubah di dapur. Semua ini soal cara orang menemukan
usaha kita.

EMPAT HAL YANG PERLU IBU LAKUKAN

1. Google Bisnisku
   Profil ini yang muncul di Google Maps. Sudah ada, tapi belum lengkap.
   Yang perlu diisi: kategori, jam buka, alamat lengkap, dua belas produk
   beserta harga, dan foto.

2. Foto
   Minimal dua puluh foto: tampak depan, isi dapur, proses pembuatan, kemasan,
   dan satu foto untuk setiap produk. Tambah dua sampai empat foto baru
   setiap bulan. Foto diambil langsung di lokasi, jangan yang dari internet.

3. Ulasan
   Setiap selesai kirim pesanan, kirim satu pesan lewat WhatsApp untuk minta
   ulasan. Contoh pesannya sudah disiapkan. Tidak boleh memberi diskon atau
   hadiah sebagai tukar ulasan. Tidak boleh meminta nilai bintang tertentu.
   Kejujuran lebih penting.

4. Informasi yang saya belum punya
   - Jam buka yang sebenarnya
   - Alamat lengkap termasuk kode pos
   - Wilayah mana saja yang bisa dikirim, dan berapa lama
   - Berapa lama pesanan besar (hajatan) perlu dipesan lebih awal
   - Apakah memakai pengawet, dan untuk produk apa saja
   - Apakah bisa custom isi hampers
   Ada di daftar pertanyaan di bawah.

YANG SAYA BUTUH JAWABANNYA

[susun pertanyaan di sini, satu per satu, bahasa sederhana]

APA YANG TIDAK AKAN KAMI LAKUKAN

Tidak membeli ulasan. Tidak membeli tautan. Tidak membuat halaman palsu
untuk kota lain. Semua itu melanggar aturan Google dan bisa membuat website
hilang dari pencarian. Apabila website hilang dari pencarian, itu juga
menghapus bukti untuk skripsi.

KALAU ADA MASALAH

Apabila jumlah pesanan dari website tiba-tiba turun atau website tidak muncul
di Google, hubungi saya. Jangan mengubah apa pun di website sendiri.
```

---

## 36. Appendix S - Change control and decision log

Every change to this plan gets logged. Without it, in three months nobody remembers why the
delivery page was refused or why the city pages were dropped.

```
DATE | CHANGE | REASON | DECIDED BY | REVERSIBLE? | REVIEW DATE
```

Seed entries:

```
2026-11-01  Dropped the /oleh-oleh-balikpapan page      Query intent is
                                                       amplang and mantau,
                                                       not kue kering
2026-11-01  Six district queries collapsed into one    Doorway abuse risk.
            page with anchored sections                Named in Google's
                                                       spam policy
2026-11-01  llms.txt kept but ranked last              Measured: 97 percent
                                                       of files get zero reads
2026-11-01  /custom-order gated on owner confirmation   Catalogue is kue
                                                       kering, not cake
2026-11-01  Track F off-page left shallow on purpose    No honest cheap route
            with explicit target list as the gate        exists; a fake plan
                                                       would be worse
2026-11-01  Training-class AI crawlers not auto-allowed Separate owner decision
                                                       from retrieval-class
```

---

## 37. Appendix T - The decision tree

When tempted by something aggressive, walk this. It takes ten seconds and it prevents the thing
that ends the project.

```
Is it something I do on MY OWN site?
  YES -> Does it show a human and a crawler the same thing?
           YES -> Is the content genuinely useful to a real buyer?
                    YES -> Ship it. Depth is the strategy.
                    NO  -> It is thin content. Do not ship it. Scaled-content-abuse risk.
           NO  -> That is cloaking. Manual action. Do not.
  NO  -> Does it touch someone else's property, reputation, or account?
           YES -> Actual harm to a real person. Not doing it. Not negotiable.
           NO  -> Is it a paid link or a paid mention?
                    YES -> Link scheme. Do not.
                    NO  -> Is it a mention I can earn honestly by being useful
                           somewhere real?
                             YES -> Do it. Disclose the connection. This is Track F.
                             NO  -> Do not.
```

Three questions decide almost every case: is it mine, is it true, and would the user be angry if
they found out how it was done.

---

## 38. Final checklist

Print this. Tick it. When every box is ticked, the strategy has been executed rather than
discussed.

```
SETUP
[ ]  branch created, baseline captured, .seo-baseline gitignored
[ ]  git tag pre-seo-YYYYMMDD
[ ]  Search Console verified, sitemap submitted
[ ]  Bing Webmaster verified, sitemap submitted
[ ]  Cloudflare Web Analytics live and firing
[ ]  AI crawler rules in robots.txt, Cloudflare check done
[ ]  bot analytics enabled, baseline recorded

TECHNICAL
[ ]  og-image resolves, placeholder resolves, zero referenced 404s
[ ]  sitemap has real lastmod per page and image entries
[ ]  product slugs live, UUID route 308s, all internal links updated
[ ]  catalogue prerendered
[ ]  metadata resolves in the initial HTML, verified via GSC URL Inspection
[ ]  twelve authored meta descriptions
[ ]  single @graph JSON-LD validated
[ ]  Offer array with per-variant availability
[ ]  FAQPage from the questions file
[ ]  Breadcrumbs on every indexable route
[ ]  LCP fix, sizes audit, bundle measured
[ ]  IndexNow live with a secret
[ ]  poweredByHeader off
[ ]  seo-check.mjs wired into CI and passing

CONTENT
[ ]  query fan-out maps written for all five head queries
[ ]  keyword to URL map finalised and in the report
[ ]  thirteen new URLs shipped, each with a brief
[ ]  every page passes the twenty-point acceptance checklist
[ ]  questions file is the single source for FAQ UI, FAQPage, GBP Q&A, panduan
[ ]  one comparison table, one HowTo, one pros-and-cons block shipped
[ ]  internal linking pass complete

LOCAL
[ ]  GBP complete: category, hours, address, products, photos, Q&A, messages
[ ]  twenty or more photos, cadence started
[ ]  NAP identical across every profile and the schema
[ ]  review flow live and compliant
[ ]  aggregator and marketplace facts audited and corrected

AI SURFACES
[ ]  entity home page shipped and linked from the Organization node
[ ]  forty-prompt library established
[ ]  baseline AI share of voice recorded across all engines
[ ]  monthly cadence scheduled

MEASUREMENT
[ ]  baseline sheet filled
[ ]  seasonal calendar in place
[ ]  monthly one-pager produced once
[ ]  decision log started

GOVERNANCE
[ ]  every section 1 constraint verified unbroken
[ ]  nothing from section 15 was done
[ ]  rollback tag exists
[ ]  this file updated with what actually happened, not with what was planned
```

---

End of Part II. Part I is the plan. These appendices are the work.

