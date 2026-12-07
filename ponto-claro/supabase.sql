-- PONTO CLARO — Banco de dados e permissões
-- Execute no SQL Editor de um projeto Supabase que você controla.
-- IMPORTANTE: substitua os e-mails de exemplo no final, antes de executar.
-- Contas são criadas separadamente em Authentication > Users.

create extension if not exists pgcrypto;

create table if not exists public.acessos (
  email text primary key,
  nome text not null,
  perfil text not null check (perfil in ('funcionario','visualizador'))
);

create unique index if not exists acessos_email_min_idx on public.acessos(lower(email));

create table if not exists public.pausas (
  id uuid primary key default gen_random_uuid(),
  dia date not null default ((now() at time zone 'America/Sao_Paulo')::date),
  saida_em timestamptz not null default now(),
  previsao_volta time without time zone not null,
  retorno_em timestamptz,
  constraint retorno_depois_saida check (retorno_em is null or retorno_em >= saida_em)
);

create unique index if not exists apenas_uma_pausa_aberta
on public.pausas ((1)) where retorno_em is null;

create index if not exists pausas_saida_idx on public.pausas (saida_em desc);

-- Não permitir inserção ou alteração direta por clientes.
revoke all on public.acessos from anon, authenticated;
revoke all on public.pausas from anon, authenticated;
grant select on public.acessos to authenticated;
grant select on public.pausas to authenticated;

alter table public.acessos enable row level security;
alter table public.pausas enable row level security;

drop policy if exists "Ler apenas meu acesso" on public.acessos;
create policy "Ler apenas meu acesso" on public.acessos
for select to authenticated
using (lower(email) = lower(auth.jwt()->>'email'));

create or replace function public.meu_perfil()
returns text
language sql stable security definer set search_path = ''
as $$
  select a.perfil from public.acessos a
  where lower(a.email) = lower(coalesce(auth.jwt()->>'email',''))
  limit 1;
$$;

revoke all on function public.meu_perfil() from public, anon;
grant execute on function public.meu_perfil() to authenticated;

drop policy if exists "Equipe autorizada acompanha" on public.pausas;
create policy "Equipe autorizada acompanha" on public.pausas
for select to authenticated
using (public.meu_perfil() in ('funcionario','visualizador'));

-- Os horários efetivos são definidos pelo servidor, não pela previsão.
create or replace function public.registrar_saida(p_previsao_volta time)
returns public.pausas
language plpgsql security definer set search_path = ''
as $$
declare v_registro public.pausas;
begin
  if public.meu_perfil() is distinct from 'funcionario' then
    raise exception 'Sem permissão para registrar saída';
  end if;
  if p_previsao_volta is null then
    raise exception 'Informe uma previsão de retorno';
  end if;
  if exists (select 1 from public.pausas where retorno_em is null) then
    raise exception 'Já existe uma saída em andamento';
  end if;

  insert into public.pausas (previsao_volta)
  values (p_previsao_volta)
  returning * into v_registro;

  return v_registro;
end;
$$;

create or replace function public.registrar_retorno()
returns public.pausas
language plpgsql security definer set search_path = ''
as $$
declare v_registro public.pausas;
begin
  if public.meu_perfil() is distinct from 'funcionario' then
    raise exception 'Sem permissão para registrar retorno';
  end if;

  update public.pausas
  set retorno_em = now()
  where id = (
    select id from public.pausas
    where retorno_em is null
    order by saida_em desc limit 1
  )
  returning * into v_registro;

  if not found then
    raise exception 'Nenhuma saída em andamento';
  end if;
  return v_registro;
end;
$$;

create or replace function public.atualizar_previsao(p_previsao_volta time)
returns public.pausas
language plpgsql security definer set search_path = ''
as $$
declare v_registro public.pausas;
begin
  if public.meu_perfil() is distinct from 'funcionario' then
    raise exception 'Sem permissão para editar previsão';
  end if;
  if p_previsao_volta is null then
    raise exception 'Informe uma previsão de retorno';
  end if;

  update public.pausas
  set previsao_volta = p_previsao_volta
  where id = (
    select id from public.pausas
    where retorno_em is null
    order by saida_em desc limit 1
  )
  returning * into v_registro;

  if not found then
    raise exception 'Nenhuma saída em andamento';
  end if;
  return v_registro;
end;
$$;

revoke all on function public.registrar_saida(time) from public, anon;
revoke all on function public.registrar_retorno() from public, anon;
revoke all on function public.atualizar_previsao(time) from public, anon;

grant execute on function public.registrar_saida(time) to authenticated;
grant execute on function public.registrar_retorno() to authenticated;
grant execute on function public.atualizar_previsao(time) to authenticated;

-- Atualizações entre dispositivos, com consulta periódica como fallback.
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'pausas'
  ) then
    alter publication supabase_realtime add table public.pausas;
  end if;
end $$;

-- ALTERE OS E-MAILS ANTES DE EXECUTAR.
-- Use exatamente os e-mails das contas em Authentication > Users.
insert into public.acessos(email, nome, perfil) values
  ('seu-email@exemplo.com', 'Funcionário', 'funcionario'),
  ('email-da-irma@exemplo.com', 'Irmã', 'visualizador'),
  ('email-do-cunhado@exemplo.com', 'Cunhado', 'visualizador')
on conflict (email) do update
  set nome = excluded.nome, perfil = excluded.perfil;
