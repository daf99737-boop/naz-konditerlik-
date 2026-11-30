-- Run this SQL in Supabase Dashboard > SQL Editor
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  price numeric not null default 0 check(price >= 0),
  created_at timestamptz not null default now()
);
create table if not exists public.invoices (
  id uuid primary key default gen_random_uuid(),
  shop_name text not null,
  invoice_date date not null default current_date,
  sale_total numeric not null default 0,
  return_total numeric not null default 0,
  net_total numeric not null default 0,
  cash numeric not null default 0,
  kaspi numeric not null default 0,
  debt numeric not null default 0,
  items jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
alter table public.products enable row level security;
alter table public.invoices enable row level security;
-- This is a shared workspace: any signed-in account can read/write its tables.
create policy "authenticated users can access products" on public.products for all to authenticated using (true) with check (true);
create policy "authenticated users can access invoices" on public.invoices for all to authenticated using (true) with check (true);
