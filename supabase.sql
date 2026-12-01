-- Zainab Craftique database. Run this once in Supabase: SQL Editor > New query > paste > Run.
-- STEP: replace every OWNER_EMAIL_HERE below with your own email (use Find and Replace),
-- the same email you will use to sign in as owner on the website.

create table if not exists public.docs (
  coll text not null,
  id text not null,
  data jsonb not null default '{}'::jsonb,
  created bigint not null default (extract(epoch from now()) * 1000)::bigint,
  primary key (coll, id)
);

alter table public.docs enable row level security;

-- Everyone can read the shop, gallery, reviews, journal and site text (not orders).
create policy "public read" on public.docs for select
  to anon, authenticated using (coll <> 'orders');

-- Only the owner can read orders.
create policy "owner read all" on public.docs for select
  to authenticated using ((auth.jwt() ->> 'email') = 'OWNER_EMAIL_HERE');

-- Anyone can send an order or custom request (insert only, cannot read others).
create policy "anyone sends orders" on public.docs for insert
  to anon, authenticated with check (coll = 'orders');

-- Only the owner can add, edit or delete anything else.
create policy "owner insert" on public.docs for insert
  to authenticated with check ((auth.jwt() ->> 'email') = 'OWNER_EMAIL_HERE');
create policy "owner update" on public.docs for update
  to authenticated using ((auth.jwt() ->> 'email') = 'OWNER_EMAIL_HERE')
  with check ((auth.jwt() ->> 'email') = 'OWNER_EMAIL_HERE');
create policy "owner delete" on public.docs for delete
  to authenticated using ((auth.jwt() ->> 'email') = 'OWNER_EMAIL_HERE');

-- Live updates for visitors and the owner.
alter publication supabase_realtime add table public.docs;

-- Photo and video storage (public to view, owner only to upload or delete).
insert into storage.buckets (id, name, public) values ('media', 'media', true)
  on conflict (id) do nothing;
create policy "owner uploads media" on storage.objects for insert
  to authenticated with check (bucket_id = 'media' and (auth.jwt() ->> 'email') = 'OWNER_EMAIL_HERE');
create policy "owner deletes media" on storage.objects for delete
  to authenticated using (bucket_id = 'media' and (auth.jwt() ->> 'email') = 'OWNER_EMAIL_HERE');
