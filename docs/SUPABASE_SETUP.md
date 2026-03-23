# Supabase Setup Guide

## 1. Add Image Column to Consultations Table

Run this SQL in your Supabase SQL Editor:

```sql
-- Add image_url column to consultations table
ALTER TABLE public.consultations
ADD COLUMN image_url text null;

-- Add comment to explain the column
COMMENT ON COLUMN public.consultations.image_url IS 'URL to the client photo stored in Supabase Storage';
```

## 2. Create a Storage Bucket

In your Supabase dashboard, go to **Storage** and create a new bucket:
- **Bucket name**: `client-photos`
- **Privacy**: Public (or Private if you prefer)

## 3. Update RLS Policies (if using Private Bucket)

If you made the bucket private, add these RLS policies in the **Storage** section:

**Allow public uploads:**
```sql
CREATE POLICY "Allow public uploads" ON storage.objects
FOR INSERT WITH CHECK (bucket_id = 'client-photos');
```

**Allow public reads:**
```sql
CREATE POLICY "Allow public reads" ON storage.objects
FOR SELECT USING (bucket_id = 'client-photos');
```

## 4. Enable CORS for Storage (if needed)

If you get CORS errors, update your bucket CORS settings in Supabase.

## Database Schema

The consultations table now has:
```
id uuid (primary key)
first_name text
last_name text
email text (unique)
phone text
treatment text
message text
preferred_date date
preferred_time text
referral text
status text (default: 'pending')
image_url text (NEW - stores URL to client photo)
created_at timestamp
```

## Image Upload Process

1. User selects an image in the consultation form
2. Image is uploaded to `client-photos/{consultation-id}.jpg`
3. The image_url is saved to the consultations table
4. Admin can view the image in the consultation drawer
