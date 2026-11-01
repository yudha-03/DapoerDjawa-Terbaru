# DapoerDjawa Load Testing

Load testing menggunakan [Artillery](https://www.artillery.io/).

## Test Scenarios

| File | Deskripsi | Durasi |
|------|-----------|--------|
| `smoke-test.yml` | Validasi semua endpoint respond | ~10 detik |
| `load-test.yml` | Simulasi traffic normal (5-20 users/sec) | ~2.5 menit |
| `stress-test.yml` | Cari breaking point (10-100 users/sec) | ~1.5 menit |

## Cara Menjalankan

```bash
# Smoke test (cepat)
npm run loadtest:smoke

# Load test normal
npm run loadtest

# Stress test (hati-hati, bisa overload server)
npm run loadtest:stress

# Generate HTML report
npx artillery run loadtest/load-test.yml --output loadtest/report.json
npx artillery report loadtest/report.json
```

## Catatan

- Backend di Render free tier - perlu di-wake dulu sebelum test
- Smoke test cocok untuk validasi setelah deploy
- Stress test hanya untuk mengukur kapasitas, jangan dijalankan terus-menerus
