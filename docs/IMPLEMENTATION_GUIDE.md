# Implementation Guide: Image Upload & Admin Status Management

## What's Been Updated

Your consultation system now includes:
- ✅ **Image Upload** - Clients can upload a photo during consultation booking
- ✅ **Image Storage** - Images are stored in Supabase Storage  
- ✅ **Admin Viewer** - Admin Dashboard displays client photos
- ✅ **Status Management** - Admin can change consultation status (already working, now with image support)

## Step 1: Update Supabase Database

### Run this SQL in your Supabase SQL Editor:

```sql
-- Add image_url column to consultations table
ALTER TABLE public.consultations
ADD COLUMN image_url text null;

-- Add comment
COMMENT ON COLUMN public.consultations.image_url 
IS 'URL to the client photo stored in Supabase Storage';
```

## Step 2: Create Storage Bucket

In your Supabase Dashboard:

1. Go to **Storage** (left sidebar)
2. Click **Create a new bucket**
3. Fill in:
   - **Bucket name**: `client-photos`
   - **Public bucket**: Toggle ON (so images are publicly accessible)
   - **File size limit**: 5MB (recommended)
4. Click **Create bucket**

### If you made it Private instead:

Go to the **Policies** tab for `client-photos` bucket and create:

```sql
-- Allow uploads
CREATE POLICY "Allow public uploads"
ON storage.objects FOR INSERT 
WITH CHECK (bucket_id = 'client-photos');

-- Allow reads
CREATE POLICY "Allow public reads"
ON storage.objects FOR SELECT 
USING (bucket_id = 'client-photos');
```

## Step 3: Test the Features

### On Home Page:
1. Click "Request a Consultation" button
2. Fill out Page 1 (Personal Info)
3. On Page 2, after selecting treatment:
   - **New**: Upload a client photo - Click "Choose Image" button
   - Preview appears below
   - Can click "Remove Image" to change selection
4. Continue to Page 3 and submit

### On Admin Dashboard:
1. Login with password: `lifestyle2026`
2. Click any consultation in the table
3. **New**: If client uploaded a photo, it displays at the top of the drawer
4. Use status dropdown to change status (Pending → Confirmed → Completed → Cancelled)
5. Status changes are instantly saved to Supabase

## Feature Details

### Image Upload (Home)
- **Location**: Page 2 of consultation form, after "Additional Notes"
- **Formats**: JPG, PNG, GIF, WebP accepted
- **Size limit**: 5MB maximum
- **Preview**: Shows before submission
- **Optional**: Image upload is not required

### Image Display (Admin)
- **Location**: Top of consultation details drawer
- **Visibility**: Only shows if client uploaded a photo
- **Size**: Responsive, max-height 280px
- **Storage**: Served from Supabase Storage (public URL)

### Status Management (Admin)
- **Location**: Table view (dropdown) and Drawer (buttons)
- **Options**: Pending → Confirmed → Completed → Cancelled
- **Persistence**: Instantly saved to Supabase
- **Real-time**: Updates reflected across all views

## Database Schema (Updated)

```sql
-- consultations table now includes:
id uuid (primary key)
first_name text (required)
last_name text
email text (required)
phone text
treatment text
message text
preferred_date date
preferred_time text
referral text
status text (default: 'pending')
image_url text (NEW) -- URL from Supabase Storage
created_at timestamp
```

## Troubleshooting

### Image not uploading?
1. Check bucket name is exactly `client-photos`
2. Verify bucket is Public in Supabase Storage settings
3. Check file size is under 5MB
4. Open browser console (F12) for error messages

### Status not changing?
1. Verify Supabase URL and key are correct in admin.html (line ~1365)
2. Ensure your Supabase project has no RLS policies blocking updates
3. Check browser console for errors

### Image not showing in admin?
1. Verify image_url column exists in consultations table
2. Check if image was successfully uploaded (file exists in bucket)
3. Open browser console to see any errors

## Security Notes

- Images are stored in a public bucket for easy display
- If you want private images, set bucket privacy to Private and create RLS policies
- Image URLs are stored in the database and linked to each consultation
- Consider resizing large images before upload for better performance

## File Changes Summary

**home.html**:
- Added image upload field on consultation Page 2
- Added cmSelectedFile variable to track selected image
- Added cmClearImage() function
- Updated cmSubmit() to upload image to Supabase Storage
- Updated cmResetForm() to clear image preview

**request.css**:
- Added `.cm-image-upload` styles
- Added `.cm-image-input-btn` button styles  
- Added `.cm-image-preview` preview styles

**admin.html**:
- Added image display section in drawer
- Updated openDrawer() to show/hide image based on image_url
- No changes to status management (already working)

**SUPABASE_SETUP.md**:
- New file with complete setup instructions

## Next Steps

1. ✅ Run SQL migration to add image_url column
2. ✅ Create client-photos bucket in Storage
3. ✅ Test image upload on home page
4. ✅ Test image display in admin dashboard
5. ✅ Verify status changes are saved to Supabase

## Support

If you encounter issues:
1. Check browser console (F12) for error messages
2. Verify all Supabase credentials are correct
3. Confirm bucket name and RLS policies
4. Check the SUPABASE_SETUP.md file for detailed configuration
