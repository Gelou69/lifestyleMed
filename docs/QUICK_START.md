# Quick Start Guide - Image Upload & Status Management

## 🚀 30-Second Setup

### Step 1: Database (1 minute)
Copy and paste into Supabase SQL Editor, then click **Execute**:

```sql
ALTER TABLE public.consultations ADD COLUMN image_url text null;
```

### Step 2: Storage (2 minutes)
1. Supabase dashboard → **Storage** (left sidebar)
2. Click **Create a new bucket**
3. Name: `client-photos`
4. Toggle **Public bucket**: **ON**
5. Click **Create bucket**

### Step 3: Done! ✅

## 📝 Testing

### Test Image Upload (on home page):
1. Go to home page
2. Click "Request a Consultation"
3. Fill out Page 1 → Click Continue
4. On Page 2, scroll down to **Upload Your Photo**
5. Click "Choose Image" and select a JPG or PNG
6. See preview appear
7. Continue and submit

### Test Image in Admin:
1. Go to admin dashboard `admin.html`
2. Login (password: `lifestyle2026`)
3. Click any consultation row with an image
4. See photo at top of drawer
5. Change status - watch it update instantly
6. Close drawer and status persists

## 🎯 What Changed

| Feature | Before | After |
|---------|--------|-------|
| Consultation Form | Text fields only | + Photo upload field |
| Admin View | No images | Shows client photos |
| Storage | Database only | Database + Cloud storage |
| Status | Manual update | Instant to Supabase |

## 📂 New Files

- `SUPABASE_SETUP.md` - Detailed setup
- `IMPLEMENTATION_GUIDE.md` - Complete guide  
- `README_UPDATES.md` - What changed

## ⚡ Quick Reference

**Image Upload Location**: Consultation Page 2, after notes field
**Image Requirements**: JPG, PNG, GIF, WebP · Max 5MB
**Admin Image View**: Top of consultation drawer
**Status Options**: Pending → Confirmed → Completed → Cancelled
**Status Persistence**: Automatic, instantly saved

## 🐛 If Something Doesn't Work

1. **Images failing to upload?**
   - Check bucket name is exactly `client-photos`
   - Confirm bucket is Public in Supabase

2. **Status not changing?**
   - Check browser console (F12) for errors
   - Verify Supabase credentials in code

3. **Images not showing?**
   - Confirm image_url column exists
   - Check Storage bucket has the file

See SUPABASE_SETUP.md for detailed troubleshooting.

## 📞 Key Credentials

- Admin password: `lifestyle2026`
- Supabase bucket: `client-photos`
- Image size limit: 5MB
- Max consultation drawer image height: 280px

---

**Everything is ready to use!** Test the features and let me know if you need any adjustments.
