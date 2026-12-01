-- Gestork: tabela única para o teste (cole no Supabase > SQL Editor > Run)
create table if not exists public.gestork_dados (
  chave text primary key,
  dados jsonb not null,
  atualizado_em timestamptz not null default now()
);
alter table public.gestork_dados enable row level security;

-- ATENÇÃO: libera leitura e escrita para quem tiver a chave anon.
-- Serve só para TESTE. Antes de vender, trocar por login (auth) e regras por usuário.
create policy "teste_ler" on public.gestork_dados for select to anon using (true);
create policy "teste_gravar" on public.gestork_dados for insert to anon with check (true);
create policy "teste_atualizar" on public.gestork_dados for update to anon using (true) with check (true);
