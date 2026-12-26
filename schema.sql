-- ============================================================
-- FABRIC PRO (SABLIBAS) — COMPLETE SUPABASE SCHEMA (V2)
-- Paste into Supabase > SQL Editor > New Query > Run
-- ============================================================

-- 1. Main Business State (Parties, Orders, Payments, Vendors, Settings & Logo)
CREATE TABLE IF NOT EXISTS public.app_state (
  id INTEGER PRIMARY KEY DEFAULT 1 CHECK (id = 1),
  revision INTEGER NOT NULL DEFAULT 1,
  payload JSONB NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Online Customer Orders (Both Party Portal Logins & Direct /order Link)
CREATE TABLE IF NOT EXISTS public.online_orders (
  id TEXT PRIMARY KEY,
  client_token TEXT,
  party_id TEXT,
  customer_name TEXT NOT NULL,
  customer_phone TEXT NOT NULL DEFAULT '',
  customer_city TEXT NOT NULL DEFAULT '',
  items JSONB NOT NULL DEFAULT '[]'::jsonb,
  delivery TEXT DEFAULT '',
  notes TEXT DEFAULT '',
  status TEXT NOT NULL DEFAULT 'New' CHECK (status IN ('New', 'Accepted', 'Declined')),
  order_id TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_online_orders_status ON public.online_orders (status);
CREATE INDEX IF NOT EXISTS idx_online_orders_party ON public.online_orders (party_id);
CREATE INDEX IF NOT EXISTS idx_online_orders_created ON public.online_orders (created_at DESC);

-- 3. Documents & Receipts Archive
CREATE TABLE IF NOT EXISTS public.documents (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  record TEXT DEFAULT '',
  notes TEXT DEFAULT '',
  doc_date TEXT NOT NULL,
  extension TEXT NOT NULL,
  size INTEGER NOT NULL DEFAULT 0,
  content_base64 TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 4. Admin Accounts (Default: admin / admin123 — changeable in Settings)
CREATE TABLE IF NOT EXISTS public.admin_users (
  username TEXT PRIMARY KEY,
  password TEXT NOT NULL,
  role TEXT NOT NULL DEFAULT 'admin',
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO public.admin_users (username, password, role)
VALUES ('admin', 'admin123', 'admin')
ON CONFLICT (username) DO NOTHING;

-- 5. Per-Party Customer Portal Accounts (Managed from Online Orders / Parties)
CREATE TABLE IF NOT EXISTS public.customer_users (
  username TEXT PRIMARY KEY,
  party_id TEXT NOT NULL,
  password TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_customer_users_party ON public.customer_users (party_id);

-- 6. Enable Row Level Security (RLS)
ALTER TABLE public.app_state ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.online_orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.documents ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.admin_users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.customer_users ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Allow all app_state" ON public.app_state;
CREATE POLICY "Allow all app_state" ON public.app_state FOR ALL USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "Allow all online_orders" ON public.online_orders;
CREATE POLICY "Allow all online_orders" ON public.online_orders FOR ALL USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "Allow all documents" ON public.documents;
CREATE POLICY "Allow all documents" ON public.documents FOR ALL USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "Allow all admin_users" ON public.admin_users;
CREATE POLICY "Allow all admin_users" ON public.admin_users FOR ALL USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "Allow all customer_users" ON public.customer_users;
CREATE POLICY "Allow all customer_users" ON public.customer_users FOR ALL USING (true) WITH CHECK (true);

-- 7. Explicit Table Grants for Supabase Anon & Authenticated Roles
GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT ALL ON TABLE public.app_state TO anon, authenticated;
GRANT ALL ON TABLE public.online_orders TO anon, authenticated;
GRANT ALL ON TABLE public.documents TO anon, authenticated;
GRANT ALL ON TABLE public.admin_users TO anon, authenticated;
GRANT ALL ON TABLE public.customer_users TO anon, authenticated;

-- 8. Enable Realtime on online_orders so Admin Bell updates live
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_publication_tables
    WHERE pubname = 'supabase_realtime' AND schemaname = 'public' AND tablename = 'online_orders'
  ) THEN
    ALTER PUBLICATION supabase_realtime ADD TABLE public.online_orders;
  END IF;
END $$;
