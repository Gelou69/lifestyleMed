-- ============================================================
-- LIFESTYLE MEDICAL SPA - CONSULTATIONS TABLE SETUP
-- Complete SQL Migration Script
-- ============================================================

-- ============================================================
-- 1. CREATE CONSULTATIONS TABLE (if it doesn't exist)
-- ============================================================
CREATE TABLE IF NOT EXISTS public.consultations (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  first_name text NOT NULL,
  last_name text NULL,
  email text NOT NULL,
  phone text NULL,
  treatment text NULL,
  message text NULL,
  preferred_date date NULL,
  preferred_time text NULL,
  referral text NULL,
  status text NULL DEFAULT 'pending'::text,
  image_url text NULL,
  created_at timestamp with time zone NULL DEFAULT now(),
  CONSTRAINT consultations_pkey PRIMARY KEY (id)
) TABLESPACE pg_default;

-- ============================================================
-- 2. ADD IMAGE_URL COLUMN (if table already exists)
-- ============================================================
-- Run this if you already have the consultations table
ALTER TABLE public.consultations
ADD COLUMN IF NOT EXISTS image_url text NULL;

-- ============================================================
-- 3. ADD COLUMN COMMENTS
-- ============================================================
COMMENT ON TABLE public.consultations IS 'Consultation requests from clients booking aesthetic treatments';

COMMENT ON COLUMN public.consultations.id IS 'Unique identifier for each consultation request';
COMMENT ON COLUMN public.consultations.first_name IS 'Client first name (required)';
COMMENT ON COLUMN public.consultations.last_name IS 'Client last name (optional)';
COMMENT ON COLUMN public.consultations.email IS 'Client email address (required)';
COMMENT ON COLUMN public.consultations.phone IS 'Client phone number (optional)';
COMMENT ON COLUMN public.consultations.treatment IS 'Treatment of interest';
COMMENT ON COLUMN public.consultations.message IS 'Additional notes from client';
COMMENT ON COLUMN public.consultations.preferred_date IS 'Requested consultation date';
COMMENT ON COLUMN public.consultations.preferred_time IS 'Requested consultation time';
COMMENT ON COLUMN public.consultations.referral IS 'How client heard about the clinic';
COMMENT ON COLUMN public.consultations.status IS 'Consultation status: pending, confirmed, completed, cancelled';
COMMENT ON COLUMN public.consultations.image_url IS 'URL to client photo stored in Supabase Storage (image_url/client-photos bucket)';
COMMENT ON COLUMN public.consultations.created_at IS 'Timestamp when consultation was submitted';

-- ============================================================
-- 4. CREATE INDEXES FOR PERFORMANCE
-- ============================================================
CREATE INDEX IF NOT EXISTS idx_consultations_email ON public.consultations(email);
CREATE INDEX IF NOT EXISTS idx_consultations_status ON public.consultations(status);
CREATE INDEX IF NOT EXISTS idx_consultations_created_at ON public.consultations(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_consultations_treatment ON public.consultations(treatment);

-- ============================================================
-- 5. ROW LEVEL SECURITY (RLS) - OPTIONAL
-- ============================================================
-- Enable RLS on consultations table
ALTER TABLE public.consultations ENABLE ROW LEVEL SECURITY;

-- Policy: Allow anonymous users to insert (submit consultations)
CREATE POLICY IF NOT EXISTS "Allow anon to insert consultations"
ON public.consultations
FOR INSERT
TO anon
WITH CHECK (true);

-- Policy: Allow anonymous users to select (read their own via admin)
CREATE POLICY IF NOT EXISTS "Allow anon to select all consultations"
ON public.consultations
FOR SELECT
TO anon
USING (true);

-- Policy: Allow anonymous users to update status
CREATE POLICY IF NOT EXISTS "Allow anon to update status"
ON public.consultations
FOR UPDATE
TO anon
USING (true)
WITH CHECK (true);

-- Policy: Allow anonymous users to delete
CREATE POLICY IF NOT EXISTS "Allow anon to delete consultations"
ON public.consultations
FOR DELETE
TO anon
USING (true);

-- ============================================================
-- 6. STORAGE BUCKET SETUP
-- ============================================================
-- Note: Storage bucket creation requires using Supabase dashboard
-- Or you can use the following API calls in your code:
-- 
-- In Supabase dashboard:
-- 1. Go to Storage (left sidebar)
-- 2. Click "Create a new bucket"
-- 3. Enter name: client-photos
-- 4. Toggle "Public bucket" ON
-- 5. Set file size limit: 5 MB
-- 6. Click Create bucket
--
-- Alternative: Use Supabase CLI
-- npx supabase storage create client-photos --public

-- ============================================================
-- 7. STORAGE RLS POLICIES (if using private bucket)
-- ============================================================
-- If you set the bucket to PRIVATE instead, use these policies:
-- 
-- CREATE POLICY "Allow public uploads"
-- ON storage.objects FOR INSERT 
-- TO anon
-- WITH CHECK (bucket_id = 'client-photos');
-- 
-- CREATE POLICY "Allow public reads"
-- ON storage.objects FOR SELECT 
-- TO anon
-- USING (bucket_id = 'client-photos');

-- ============================================================
-- 8. GRANT PERMISSIONS
-- ============================================================
GRANT USAGE ON SCHEMA public TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.consultations TO anon;

-- ============================================================
-- 9. TEST DATA (OPTIONAL - for development only)
-- ============================================================
-- Uncomment to add sample data for testing:
-- INSERT INTO public.consultations (
--   first_name, last_name, email, phone, treatment, message,
--   preferred_date, preferred_time, referral, status, image_url, created_at
-- ) VALUES (
--   'Emma', 'Johnson', 'emma@example.com', '(313) 555-0123',
--   'Botox', 'First time, want natural results',
--   CURRENT_DATE + INTERVAL '7 days', '10:00 AM', 'Google', 'pending',
--   NULL, now()
-- );

-- ============================================================
-- 10. VERIFICATION QUERIES
-- ============================================================
-- Run these to verify your setup:

-- Check table exists and has all columns:
-- SELECT column_name, data_type, is_nullable 
-- FROM information_schema.columns 
-- WHERE table_name = 'consultations' 
-- ORDER BY ordinal_position;

-- Check indexes:
-- SELECT indexname FROM pg_indexes 
-- WHERE tablename = 'consultations';

-- Check RLS policies:
-- SELECT * FROM pg_policies 
-- WHERE tablename = 'consultations';

-- Count consultations:
-- SELECT COUNT(*) FROM public.consultations;

-- ============================================================
-- MIGRATION COMPLETE
-- ============================================================
-- Your consultations table is now ready for:
-- 1. Client consultation submissions
-- 2. Image uploads to Supabase Storage
-- 3. Admin status management
-- 4. Full CRUD operations
--
-- Next steps:
-- 1. Create 'client-photos' storage bucket via Supabase dashboard
-- 2. Test image upload from home page
-- 3. Verify admin dashboard displays images
-- 4. Deploy to production
-- ============================================================
