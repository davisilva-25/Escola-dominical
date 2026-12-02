-- Cole este arquivo inteiro no SQL Editor do Supabase e clique em Run.
create table if not exists app_state (
  id int primary key,
  data jsonb not null default '{}'::jsonb,
  rev int not null default 0,
  updated_at timestamptz not null default now()
);
insert into app_state (id) values (1) on conflict (id) do nothing;

alter table app_state enable row level security;

-- Só quem está logado lê e altera. Ninguém cria ou apaga linhas pelo app.
create policy "logados leem" on app_state for select to authenticated using (true);
create policy "logados editam" on app_state for update to authenticated using (true) with check (true);
