# Fabric Pro (SABLIBAS) — V2 Complete Vercel & Supabase Package

## What's Included in V2
1. **Dynamic Company Logo Everywhere:** Upload your logo once in Admin `Settings & Backup` — it automatically syncs to Supabase and displays on the **Login Page**, **Admin Portal Sidebar**, and **Customer / Client Portal Header**.
2. **Per-Party Customer Portal Login:** Create/reset or disable party logins from `Parties -> Portal login` or `Online Orders -> Customer portal accounts`. Customers sign in at the main URL (`/`) with their party ID (e.g. `pty-00001`) and password to submit orders and track live order statuses.
3. **Direct Client Order Link (`/order`):** Clients without a login can still submit orders directly via `https://your-site.vercel.app/order`.
4. **Top Notification Bell (🔔) + Delete Online Orders:** Live badge counter on Admin header, plus a Delete button on every incoming order.

## Quick Setup
1. Run `schema.sql` in **Supabase -> SQL Editor** (safe to run even if tables already exist — it adds `customer_users` and permissions without deleting existing data).
2. Upload all 6 files (inside the folder, not the folder itself) to your GitHub repo root (`sablibas776-boop/fabricportal`).
3. Vercel will auto-deploy in 15-20 seconds!
