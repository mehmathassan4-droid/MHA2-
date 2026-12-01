MHA Version 52 — Urdu Notes

Version 51 کو بنیاد بنا کر متعلقہ تبدیلیاں کی گئی ہیں؛ پرانے ورژن کی فولڈرز/فائلیں ZIP میں شامل نہیں۔

• Stock Received میں New MRP فی بیچ محفوظ ہوتا ہے؛ Product Master یا پرانے بیچ کا MRP خود سے تبدیل نہیں ہوتا۔
• Order میں OLD MRP (سبز) یا NEW MRP (سرخ) منتخب کیا جا سکتا ہے؛ منتخب MRP انوائس آئٹم میں محفوظ ہوتا ہے۔
• Backup Archive میں Remove File صرف آرکائیو سے انوائس ہٹاتا ہے؛ سیل اور پیمنٹ ریکارڈ برقرار رہتے ہیں۔
• Delete Invoice انوائس/آرڈر اور متعلقہ پیمنٹس، ریٹرنز اور متعلقہ اسٹاک موومنٹس حذف کرتا ہے، جس سے سیلز ٹوٹل میں وہ آرڈر شامل نہیں رہتا۔ Remove All اور Delete All الگ الگ ہیں؛ Delete All سے پہلے بیک اپ ڈاؤن لوڈ کرنے کی تصدیق دی جاتی ہے۔
• Admin کا Backup مکمل متعلقہ ڈیٹا بشمول invoices اور feedback export کرتا ہے۔ Worker کے backup export میں invoices/payment archive شامل نہیں، اور Cloud Backup فائل لسٹ Admin-only دکھائی جاتی ہے۔
• اندرونی صفحات کا Back بٹن چھوٹا کیا گیا۔

اہم: موبائل پر فائل کا حقیقی مقامی ذخیرہ صرف اس فون کے Download/Save عمل سے بنتا ہے۔ Admin کے فون پر مکمل backup محفوظ کرنے کے لیے Admin اکاؤنٹ سے Save Backup to Phone استعمال کریں۔ Cloud database میں موجود shared order records کو صرف frontend تبدیلی سے ہر worker کے لیے مکمل طور پر چھپانا ممکن نہیں؛ اس کے لیے Supabase/Firestore کے server-side security rules بھی ضروری ہیں۔


Version 53 login recovery update:
- Login error for Invalid login credentials now gives clear guidance.
- Forgot Password sends a Supabase password reset email to the entered email.
- Opening the reset link lets the user set and confirm a new password inside MHA.
- This does not create or approve an account. The email must already belong to the same MHA Supabase project.
- Multiple phones can use the same account only with the same registered email and current password.
