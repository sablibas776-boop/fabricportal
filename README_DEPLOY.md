# Fabric Pro (SABLIBAS) — Vercel & Supabase Deployment Guide

## 1. Setup Supabase Database
1. Create a free project at https://supabase.com
2. Open **SQL Editor -> New Query**, paste the full contents of `schema.sql`, and click **Run**.
3. Go to **Project Settings -> API** and copy your **Project URL** and **anon public key**.

## 2. Connect Supabase
- **Option A (Before Deploy — Recommended):** Open `supabase-config.js` and paste your `SUPABASE_URL` and `SUPABASE_ANON_KEY`.
- **Option B (After Deploy):** Login to Admin (`admin` / `admin123`), open **Settings & Backup -> Supabase Cloud Sync**, paste your URL & Anon Key, and click **Save & Connect Supabase** (then click **Sync Local Data to Supabase** once to upload all pre-loaded SABLIBAS records).

## 3. Deploy Live on Vercel
1. Upload this folder to GitHub or import it directly at https://vercel.com/new
2. Framework Preset: **Other** (static HTML, zero build command needed).
3. Click **Deploy**.

## 4. Live URLs
- **Admin Login & Main Portal:** `https://your-project.vercel.app/`
  - Default Login: `admin` / `admin123` (changeable in Settings)
  - Opens directly to **Dashboard** with **Top Notification Bell (🔔)** for instant Online Orders access.
- **Direct Client Order Link:** `https://your-project.vercel.app/order`
  - Client ONLY sees the Order Filling Form (no login, no admin portal).
  - Submitted orders appear live on Admin's **Top Bell (🔔)** and **Online Orders** page.
