# Template Email DapoerDjawa - Supabase Auth

Panduan: Buka Supabase Dashboard → Authentication → Email Templates
Paste masing-masing template sesuai jenisnya.

> **PENTING**: Supabase pakai variabel template:
> - `{{ .ConfirmationURL }}` — link konfirmasi (signup, invite, reset)
> - `{{ .Token }}` — kode OTP 6 digit
> - `{{ .TokenHash }}` — hash token untuk link
> - `{{ .SiteURL }}` — URL website
> - `{{ .Email }}` — email penerima

---

## 1. Confirm Signup (OTP Registrasi)
**Subject:** `Kode Verifikasi DapoerDjawa`

## 2. Magic Link (OTP Google OAuth)
**Subject:** `Kode Verifikasi DapoerDjawa`

## 3. Reset Password
**Subject:** `Reset Password DapoerDjawa`

## 4. Invite User (Undangan Admin)
**Subject:** `Undangan Admin DapoerDjawa`

## 5. Change Email Address
**Subject:** `Konfirmasi Perubahan Email DapoerDjawa`

---

Lihat file HTML masing-masing di folder ini.
