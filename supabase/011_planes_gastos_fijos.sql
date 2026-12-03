-- Rivendel · planes con Lorenzo y gastos fijos
-- Se puede ejecutar más de una vez.

-- Planes: parques, actividades, sitios… con lugar, favorito y las veces que fuisteis.
create table if not exists plans (
  id uuid primary key,
  household_id uuid not null references households(id) on delete cascade,
  name text not null,
  kind text not null default 'actividad' check (kind in ('parque', 'actividad', 'comer', 'excursion', 'casa')),
  tags text[] not null default '{}',
  place text,
  lat double precision,
  lng double precision,
  note text,
  favorite boolean not null default false,
  done_log date[] not null default '{}',
  created_by text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists plans_household on plans(household_id);
alter table plans enable row level security;
drop policy if exists "planes: miembros" on plans;
create policy "planes: miembros" on plans for all using (is_member(household_id)) with check (is_member(household_id));
do $$ begin alter publication supabase_realtime add table plans; exception when duplicate_object then null; end $$;

-- Las ideas de planes que había en Pendientes pasan a Planes (no se borran de la tabla de pendientes).
insert into plans (id, household_id, name, kind, tags, note, done_log, created_by, created_at, updated_at)
select t.id, t.household_id, t.text,
       case when 'casa' = any(t.tags) then 'casa' else 'actividad' end,
       coalesce(t.tags, '{}'), t.note,
       case when t.done and t.done_at is not null then array[t.done_at::date] else '{}'::date[] end,
       t.created_by, t.created_at, now()
from todos t
where t.list = 'ideas'
  and not exists (select 1 from plans p where p.id = t.id);

-- Gastos fijos: los domiciliados se cobran solos (no salen en Hoy ni avisan).
alter table todos add column if not exists autopay boolean not null default false;

select (select count(*) from plans) as planes, (select count(*) from todos where list = 'pagos') as gastos_fijos;
