-- Rode este arquivo inteiro no Supabase: SQL Editor > New query > Run

create table public.docs (
  id uuid primary key default gen_random_uuid(),
  col text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
create index docs_col_idx on public.docs (col);

alter table public.docs enable row level security;
create policy "equipe le" on public.docs for select to authenticated using (true);
create policy "equipe insere" on public.docs for insert to authenticated with check (true);
create policy "equipe altera" on public.docs for update to authenticated using (true) with check (true);
create policy "equipe exclui" on public.docs for delete to authenticated using (true);

alter publication supabase_realtime add table public.docs;

-- fotos
insert into storage.buckets (id, name, public) values ('fotos', 'fotos', true) on conflict do nothing;
create policy "equipe envia fotos" on storage.objects for insert to authenticated with check (bucket_id = 'fotos');
create policy "fotos visiveis" on storage.objects for select using (bucket_id = 'fotos');
