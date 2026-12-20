-- 1. Create auto-incrementing G Music receipts table (starts at #905)
CREATE SEQUENCE IF NOT EXISTS gmusic_invoice_seq START WITH 905 INCREMENT BY 1;

CREATE TABLE IF NOT EXISTS public.gmusic_receipts (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  invoice_no integer NOT NULL UNIQUE DEFAULT nextval('gmusic_invoice_seq'),
  receipt_date date NOT NULL,
  customer_name text NOT NULL,
  customer_phone text NOT NULL,
  whatsapp_phone text,
  payment_mode text NOT NULL CHECK (payment_mode IN ('UPI', 'Cash')),
  transaction_id text,
  description text NOT NULL DEFAULT 'Slot Booking Of Song',
  qty integer NOT NULL DEFAULT 1,
  amount numeric(12, 2) NOT NULL,
  pdf_url text,
  created_at timestamptz NOT NULL DEFAULT now()
);

-- 2. Create public storage bucket for PDF receipts (1 GB free tier)
INSERT INTO storage.buckets (id, name, public)
VALUES ('receipts', 'receipts', true)
ON CONFLICT (id) DO NOTHING;

-- 3. Enable RLS & policies
ALTER TABLE public.gmusic_receipts ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow G Music receipt access" ON public.gmusic_receipts
  FOR ALL USING (true) WITH CHECK (true);

CREATE POLICY "Allow receipt PDF uploads" ON storage.objects
  FOR ALL USING (bucket_id = 'receipts') WITH CHECK (bucket_id = 'receipts');
