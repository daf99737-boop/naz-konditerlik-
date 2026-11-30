# Наз — Накладной (prototype)

## Included
- 3 pages/tabs: invoice, product catalog, invoice history
- Product price editing shared by authenticated users
- Invoice line items and returns
- Cash/Kaspi/debt totals validation against net total
- Print-to-PDF workflow
- Date filter and aggregate cash/Kaspi/debt/return reporting
- Supabase auth and shared database with realtime updates

## Setup (Supabase)
1. Create a project at https://supabase.com and open Project Settings > API.
2. Copy the Project URL and anon/public key.
3. Open `index.html` in a text editor and replace `YOUR_SUPABASE_URL` and `YOUR_SUPABASE_ANON_KEY` near the bottom.
4. In Supabase SQL Editor, paste and run `schema.sql`.
5. In Authentication settings, for quick signup testing you may disable email confirmations; otherwise users confirm email before login.
6. Upload the project to GitHub (both `index.html` and `schema.sql`, README optional).
7. Deploy the repository via https://vercel.com (or GitHub Pages). For a plain HTML site, Vercel import works with no build command; use the root directory.
8. Open the deployed site, register/sign in. Create separate accounts for users, or share one login (separate accounts are better).

## Important
This starter uses a shared workspace policy: any signed-in account can access all products and invoices. Do not publish the Supabase service-role key. Only use the anon/public key in this frontend. For stronger access control, add workspace membership and more restrictive policies.
