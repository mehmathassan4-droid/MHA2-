MHA VERSION 49 — URDU NOTES

یہ ورژن MHA Version 48 کے موجودہ پروجیکٹ پر محدود تبدیلیوں کے ساتھ بنایا گیا ہے۔

تبدیلیاں:
1. موبائل/براؤزر Back: اندرونی صفحے پر Back دبانے سے Dashboard پر واپس آئے گا۔ Dashboard پر اگلا Back براؤزر/PWA کے معمول کے مطابق ایپ سے باہر جائے گا۔
2. Dashboard Sales Trend: آخری 30 دن اور آخری 7 دن کے حقیقی روزانہ سیلز ڈیٹا کی لائن دکھاتا ہے۔ چارٹ میں اصل ریکارڈ استعمال ہوتے ہیں، کوئی مصنوعی سیلز ڈیٹا نہیں بنایا گیا۔
3. تاریخ کے خانوں میں Day، Month (نمبر + نام) اور Year کے فوری انتخاب شامل ہیں۔ موجودہ تاریخ سے selectors sync ہوتے ہیں؛ خالی تاریخ خود سے record میں نہیں بھری جاتی۔
4. Service Worker cache version اپڈیٹ کیا گیا تاکہ نئی app.js لوڈ ہو۔

باقی ایپ، زبان، Supabase URL/key، ڈیٹا اسکیمہ اور دیگر modules میں جان بوجھ کر تبدیلی نہیں کی گئی۔

چیک:
- app.js JavaScript syntax: PASS (node --check)
- sw.js JavaScript syntax: PASS (node --check)
- ZIP structure: فائلیں ZIP کے root میں ہیں، nested project folder نہیں۔
- Live Supabase / Android device test: اس ماحول میں نہیں کیا گیا۔
