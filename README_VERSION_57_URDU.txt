MHA VERSION 57 — ORDER FORM + PRODUCT IMAGE GALLERY

Changes in this version
1. Added an Order Form tile to the bottom of Dashboard Quick Access.
2. Order Form is available to both Admin and Worker/Booker accounts.
3. Product form now has an optional Product Image upload field. Select an image from the phone gallery.
4. Product images are stored in Supabase Storage bucket: mha-product-images.
5. Order Form lists products with uploaded images only, alphabetically by product name.
6. Store selector is at the top. Each product card shows its name, image, MRP and quantity control.
7. Cost, purchase rate, profit, default sale price, and page number are not shown in Order Form.
8. Done — Create Order saves a normal MHA order for the selected store. The order uses the selected store's configured sale price internally; the sale price is not displayed in the picture catalogue.
9. Product images are only shown on the Order Form page, not in the regular order search/list.

IMPORTANT SETUP — REQUIRED ONCE
Before uploading product images:
1. Open Supabase Dashboard for the same project used by MHA.
2. Open SQL Editor.
3. Open SUPABASE_SETUP.sql from this ZIP, copy the full SQL into SQL Editor and run it.
   This file includes the Storage bucket and access policies for product images.
4. Refresh MHA, open Products, edit/add a product, choose Product Image, and Save Product.

Notes
- Existing product records and existing orders are retained; no migration or deletion is performed.
- Image upload requires internet and a signed-in MHA user.
- Image file limit in the app is 4 MB. Supported formats: JPG, PNG, WEBP, GIF.
- The Order Form shows only products with an uploaded image.
- A store must have a sale price configured for a product before that product can be included in a submitted order.
- The app has been syntax-checked and ZIP integrity-checked. Real Supabase Storage upload and live order submission still need to be tested in your own project after running the SQL.
