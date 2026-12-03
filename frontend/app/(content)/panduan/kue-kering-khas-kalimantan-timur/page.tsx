import type { Metadata } from 'next';
import Link from 'next/link';

import { STORE_NAME, STORE_DOMAIN } from '@/lib/store-defaults';

const pageTitle = 'Kue Kering Khas & Oleh-Oleh Favorit di Kalimantan Timur';
const pageDescription =
  `Panduan lengkap kue kering oleh-oleh favorit di Balikpapan dan Kalimantan Timur dari ${STORE_NAME}. Ketahui varian terpopuler, kemasan aman untuk perjalanan udara, dan cara pemesanan online.`;

export const metadata: Metadata = {
  title: pageTitle,
  description: pageDescription,
  alternates: { canonical: '/panduan/kue-kering-khas-kalimantan-timur' },
  openGraph: {
    title: `${pageTitle} | ${STORE_NAME}`,
    description: pageDescription,
    url: `${STORE_DOMAIN}/panduan/kue-kering-khas-kalimantan-timur`,
    siteName: STORE_NAME,
    type: 'article',
    locale: 'id_ID',
  },
  twitter: {
    card: 'summary_large_image',
    title: `${pageTitle} | ${STORE_NAME}`,
    description: pageDescription,
  },
};

export default function KueKeringKhasKalimantanTimurPage() {
  return (
    <article>
      <h1 className="mb-4 text-2xl font-bold text-gray-900 md:text-3xl">
        Kue Kering Khas &amp; Oleh-Oleh Favorit di Kalimantan Timur
      </h1>
      <p className="mb-10 text-sm text-gray-500">
        Panduan oleh-oleh kue kering produksi rumahan {STORE_NAME}, Balikpapan, Kalimantan Timur
      </p>

      <div className="space-y-10 text-gray-700">
        <section>
          <p className="leading-relaxed">
            Di Balikpapan, Samarinda, dan wilayah Kalimantan Timur pada umumnya, kue kering rumahan
            menjadi salah satu pilihan suguhan tamu sekaligus oleh-oleh keluarga yang paling diminati
            sepanjang tahun. Mulai dari perayaan hari besar hingga buah tangan perjalanan dinas,
            varian klasik seperti{' '}
            <Link href="/product/nastar-classic" className="font-medium text-gray-900 underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
              Nastar Classic
            </Link>
            ,{' '}
            <Link href="/product/kastengel-keju" className="font-medium text-gray-900 underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
              Kastengel Keju
            </Link>
            , dan{' '}
            <Link href="/product/kue-kacang" className="font-medium text-gray-900 underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
              Kue Kacang
            </Link>{' '}
            tetap menjadi favorit karena cita rasanya yang akrab dan daya tahannya yang baik saat
            dibawa bepergian.
          </p>
        </section>

        <section>
          <h2 className="mb-3 text-lg font-bold text-gray-900">
            Mengapa Kue Kering Rumahan Populer sebagai Oleh-Oleh dari Balikpapan?
          </h2>
          <p className="mb-4 leading-relaxed">
            Sebagai kota gerbang utama Kalimantan Timur dan penopang mobilitas menuju Ibu Kota
            Nusantara (IKN), Balikpapan memiliki arus tamu dan pelancong yang tinggi. Dibandingkan
            kue basah yang hanya bertahan 1 sampai 2 hari di suhu ruang, kue kering menawarkan
            keunggulan praktis untuk perjalanan darat maupun penerbangan jarak jauh.
          </p>
          <ul className="space-y-3 pl-5 list-disc leading-relaxed">
            <li>
              <strong>Daya tahan hingga 2-3 bulan</strong> - praktis dibawa ke luar kota atau luar
              pulau tanpa memerlukan pendingin selama perjalanan.
            </li>
            <li>
              <strong>Kemasan toples ringan</strong> - tersedia dalam ukuran 300 gram dan 500 gram
              yang mudah disusun di dalam koper kabin atau tas oleh-oleh.
            </li>
            <li>
              <strong>Cocok untuk semua kalangan</strong> - pilihan rasa manis, gurih keju, hingga
              cokelat memudahkan Anda menyesuaikan selera penerima di rumah maupun rekan kantor.
            </li>
          </ul>
        </section>

        <section>
          <h2 className="mb-3 text-lg font-bold text-gray-900">
            Varian Kue Kering Favorit di Kalimantan Timur
          </h2>
          <p className="mb-4 leading-relaxed">
            Dari 12 varian yang diproduksi oleh {STORE_NAME} di Balikpapan, berikut beberapa jenis
            kue kering yang paling sering dipilih sebagai buah tangan maupun suguhan keluarga di
            Kalimantan Timur.
          </p>
          <ul className="space-y-3 pl-5 list-disc leading-relaxed">
            <li>
              <strong>
                <Link href="/product/nastar-classic" className="underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
                  Nastar Classic
                </Link>
                {' '}&amp;{' '}
                <Link href="/product/nastar-daun" className="underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
                  Nastar Daun
                </Link>
              </strong>{' '}
              - selai nanas racikan rumahan yang seimbang antara manis dan asam segar, dibalut kulit
              mentega yang lembut.
            </li>
            <li>
              <strong>
                <Link href="/product/kastengel-keju" className="underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
                  Kastengel Keju
                </Link>
              </strong>{' '}
              - pilihan utama bagi penyuka rasa gurih dengan taburan keju panggang yang renyah.
            </li>
            <li>
              <strong>
                <Link href="/product/kue-kacang" className="underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
                  Kue Kacang
                </Link>
              </strong>{' '}
              - tekstur padat dan aroma kacang sangrai yang kuat, sangat tahan guncangan selama
              pengiriman atau perjalanan udara.
            </li>
            <li>
              <strong>
                <Link href="/product/putri-salju" className="underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
                  Putri Salju
                </Link>
                {' '}&amp;{' '}
                <Link href="/product/sagu-keju" className="underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
                  Sagu Keju
                </Link>
              </strong>{' '}
              - lumer di mulut dan digemari untuk hantaran keluarga besar.
            </li>
          </ul>
        </section>

        <section>
          <h2 className="mb-3 text-lg font-bold text-gray-900">
            Tips Membawa Kue Kering untuk Perjalanan Udara &amp; Pengiriman Luar Kota
          </h2>
          <p className="mb-4 leading-relaxed">
            Karena beberapa varian seperti{' '}
            <Link href="/product/lidah-kucing" className="underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
              Lidah Kucing
            </Link>{' '}
            dan{' '}
            <Link href="/product/sagu-keju" className="underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
              Sagu Keju
            </Link>{' '}
            memiliki tekstur yang sangat rapuh, perhatikan cara pengemasan berikut agar kue tetap
            utuh sampai tujuan:
          </p>
          <ul className="space-y-2 pl-5 list-disc leading-relaxed">
            <li>Lapisi setiap toples dengan bubble wrap secara individual sebelum dimasukkan ke kardus.</li>
            <li>Isi rongga kosong di dalam kardus dengan kertas atau busa pelindung agar toples tidak bergeser.</li>
            <li>Pilih ukuran 300 gram apabila ingin membawa beberapa varian sekaligus di bagasi kabin.</li>
            <li>
              Untuk pengiriman dari Balikpapan ke kota lain di Kalimantan Timur maupun luar pulau,
              setiap pesanan di {STORE_NAME} dikemas dengan kardus berlapis dan bubble wrap per
              toples.
            </li>
          </ul>
        </section>

        <section className="rounded-2xl border border-gray-100 bg-gray-50 p-6 md:p-8">
          <h2 className="mb-3 text-lg font-bold text-gray-900">
            Pesan Kue Kering dari Balikpapan
          </h2>
          <p className="leading-relaxed">
            Jelajahi seluruh varian kami di halaman{' '}
            <Link href="/kue-kering" className="font-medium text-gray-900 underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
              Katalog Kue Kering {STORE_NAME}
            </Link>
            , cek informasi cakupan kurir di{' '}
            <Link href="/delivery-balikpapan" className="font-medium text-gray-900 underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
              Pengiriman Balikpapan &amp; Luar Kota
            </Link>
            , atau pelajari tips menjaga kerenyahan di{' '}
            <Link href="/panduan/cara-menyimpan-kue-kering" className="font-medium text-gray-900 underline decoration-gray-300 underline-offset-2 hover:decoration-gray-900">
              Cara Menyimpan Kue Kering
            </Link>
            .
          </p>
        </section>
      </div>
    </article>
  );
}
