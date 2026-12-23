# Bross Medi — Personal Creative Portfolio

Premium, responsive portfolio for Ede David (Bross Medi), with a Supabase-powered admin starter.

## Included
- Public portfolio website and responsive styling
- Private admin sign-in at /admin.html
- Edit hero headline, introduction and basic theme colours
- Add projects and upload image/video media to Supabase Storage
- Supabase schema in supabase/schema.sql

## Deploy
1. Create a free Supabase project at https://supabase.com/.
2. Run supabase/schema.sql in the Supabase SQL Editor.
3. In Project Settings → API, copy the Project URL and anon/public key into config.js.
4. In Supabase Authentication, create your administrator user. Disable public sign-ups after creating your account.
5. Connect this GitHub repository to Cloudflare Pages. Set the build command to blank and output directory to / (root).
6. Visit /admin.html and sign in.

## Security and limitations
- Never place the Supabase service_role key in this website. Only the anon/public key belongs in config.js.
- The starter RLS policies grant write access to authenticated users. Keep public sign-ups disabled and create only your own trusted admin account.
- Supabase free-tier quotas and file size limits apply. This starter limits individual uploads to 50 MB.
- Instagram profile links do not provide reliable direct media URLs. Upload your original images/videos through the admin studio.
- The Back Room is listed as a film project in development/production; do not describe it as a released film until it is released.

## Contact
dreamlinevisualsltd@gmail.com · +234 903 809 2952
