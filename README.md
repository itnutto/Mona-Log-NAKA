# Strawberry Diary 🍓

Static HTML/CSS/JavaScript diary app using Supabase Auth + PostgreSQL, ready for Vercel.

## Included
- Email/password registration and login
- Google OAuth login (requires Google provider setup in Supabase)
- Per-user diary data protected by Row Level Security (RLS)
- Add, edit, delete activities
- Daily, monthly, yearly summaries and table view
- Excel export with SheetJS
- Light/dark theme
- No legacy data migration (fresh start)

## 1. Create Supabase project
1. Create a project at https://supabase.com/dashboard.
2. Open **SQL Editor** and run `supabase/schema.sql`.
3. Open **Project Settings → API** (or API Keys).
4. Copy the **Project URL** and the **Publishable key** (`sb_publishable_...`).
5. Open `index.html` and replace:
   - `YOUR_SUPABASE_PROJECT_URL`
   - `YOUR_SUPABASE_PUBLISHABLE_KEY`

The publishable key is intended for browser use. Never put a secret key or `service_role` key in this project.

## 2. Enable Email authentication
In Supabase Dashboard:
1. Go to **Authentication → Providers → Email**.
2. Enable Email provider.
3. Configure email confirmation as desired.
4. For production, configure SMTP so confirmation and password reset emails can be delivered reliably.

## 3. Enable Google login
1. In Google Cloud Console create/configure an OAuth Client ID for a Web application.
2. Add the Supabase callback URL shown in **Supabase → Authentication → Providers → Google** to Google Authorized redirect URIs. It usually looks like:
   `https://YOUR_PROJECT_REF.supabase.co/auth/v1/callback`
3. Copy the Google Client ID and Client Secret into the Supabase Google provider settings.
4. Enable the Google provider.
5. In Supabase **Authentication → URL Configuration**, set:
   - Site URL: your deployed Vercel URL, e.g. `https://your-project.vercel.app`
   - Redirect URLs: add your Vercel URL and local development URL, e.g. `http://localhost:3000`
6. Save changes.

Google OAuth will not work until these provider credentials and redirect URLs are configured.

## 4. Run locally
You can open `index.html` directly for basic testing, but using a local server is recommended:
- VS Code Live Server, or
- `npx serve .`

## 5. Deploy to Vercel
1. Push this folder to a GitHub repository.
2. In Vercel choose **Add New → Project** and import the repository.
3. Framework Preset: **Other**.
4. Build Command: leave empty.
5. Output Directory: `.` (or leave the default if Vercel detects the static site).
6. Deploy.
7. Add the final Vercel URL to Supabase **Authentication → URL Configuration** and Google OAuth authorized domains/redirect configuration as applicable.
8. Redeploy if you changed source files.

No Vercel environment variable is required for this static HTML version because the Supabase URL and publishable key are public browser configuration values embedded in `index.html`. RLS is the security boundary.

## Data privacy
- Every query is made for the signed-in user and RLS independently enforces ownership.
- The browser only receives the Supabase publishable key.
- Never expose a Supabase secret key or `service_role` key in frontend code.
- This fresh-start setup does not import existing localStorage records.

## Files
- `index.html`: application
- `supabase/schema.sql`: database schema and RLS policies
- `vercel.json`: static hosting headers/config
