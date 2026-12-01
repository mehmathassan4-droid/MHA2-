MHA VERSION 54 — Google Sign-In + Worker Self-Registration

Changes:
- Added Continue with Google using Supabase OAuth.
- Worker registration now collects full name, phone, email and an MHA password.
- Registration creates the Supabase Auth account from the app and submits a pending profile request; no manual Auth > Users entry is needed for each worker.
- Admin approval/rejection now reports success or the actual error.
- Added Reject Request action and clearer pending/approved feedback.
- Existing business data is not deleted or reset.

ONE-TIME SETUP REQUIRED (do not skip):
1. In Supabase SQL Editor, run MHA_V54_AUTH_GOOGLE_WORKER_REQUEST.sql.
2. In Supabase Dashboard > Authentication > Providers > Google, enable Google and add Google OAuth Client ID and Client Secret.
3. In Authentication > URL Configuration, add the deployed MHA URL as Site URL/Redirect URL. Use the exact GitHub Pages URL/path.
4. In Google Cloud Console, create OAuth Web Client credentials and set the Supabase Auth callback URL shown in Supabase's Google provider setup as the Authorized redirect URI.
5. Test email registration with a new worker email. They set an MHA account password (not their Gmail password). If email confirmation is enabled in Supabase, they must confirm email before email/password sign-in.
6. Test Continue with Google. New Google users become pending until Owner Admin approves; existing approved users sign in.

Important: Google OAuth cannot be activated by code alone; provider credentials and redirect URLs must be configured in Supabase/Google once. Do not put Google Client Secret or Supabase service_role key in app.js or any public file.
