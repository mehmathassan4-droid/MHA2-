MHA VERSION 56 — EMAIL/PASSWORD + ACCESS REQUEST

Is version mein sirf login/request page ki requested changes ki gayi hain.

- Continue with Google hata diya gaya hai.
- Phone number field hata di gayi hai.
- Owner Admin email ka extra footer hata diya gaya hai.
- Login: email + MHA account password.
- New request: Full Name + Email + MHA password + Worker/Admin selection.
- Admin approval ke baad profile approved hoti hai.
- Forgot Password / Reset Password rakha gaya hai.
- Baqi app screens aur data structure ko jaan-boojh kar nahi badla.

Supabase: SQL file MHA_V55_EMAIL_PASSWORD_REQUEST.sql ko ek martaba SQL Editor mein run karein.
Email confirmation agar Supabase Auth mein enabled hai to new user ko email verification complete karni hogi.

Logo ka dominant green: #35D056 (RGB 53, 208, 86).
Existing UI green: #1C8B4A / #176C3E — existing design colors preserved.

Version 56 UI changes: removed old/new MRP selection and selected-MRP line from order product cards; compact product card with status, batch, expiry, MRP and smaller quantity controls. Removed New MRP input and column from stock receipt UI. Existing stored receipt data is preserved.
