MHA VERSION 58 — ORDER FORM IMAGE PICKER, LOGO & OPENING STOCK IMPROVEMENTS

Changes in this version
1. Order Form tile is placed near Orders on the dashboard for quick access. It is visible to Admin and Worker/Booker accounts.
2. Product Image selection uses an MHA-styled Choose Image from Gallery button with the phone's native image picker; no third-party picker UI is used.
3. After selecting an image, the selected filename, file size and preview appear in the Product form. Press Save Product / Update Product to upload the image to Supabase Storage and save it with the product.
4. Product image upload status is shown while the image is being uploaded. Images are limited to 4 MB.
5. Order Form product cards show the medicine name first, then the image, pack/catalog detail and MRP.
6. MHA logo image is shown on the initial loading screen. Dashboard/header logo is slightly larger.
7. Form fields, labels and buttons have been made more compact while retaining readable text.
8. Opening Stock product list is collapsed initially. Press Show All Products to reveal the product list, search and enter opening quantities/rates; press Hide Products to collapse it again.

REQUIRED SETUP FOR PRODUCT IMAGES
The same Supabase Storage setup from Version 57 remains required. If it has already been run successfully on the same Supabase project, do not run it again. Otherwise, open SUPABASE_SETUP.sql in this ZIP and run the product-image Storage section in the Supabase SQL Editor.

IMPORTANT
- Existing products, orders, stock and Supabase data are not intentionally deleted or reset.
- Selecting an image only previews it; Save Product / Update Product uploads and attaches it to the product.
- Actual image upload and order creation must be tested in the connected Supabase project. JavaScript syntax and ZIP integrity have been checked; no live Supabase operation is claimed as tested.
