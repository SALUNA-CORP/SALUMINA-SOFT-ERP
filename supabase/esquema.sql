create table if not exists empresas (
  id uuid primary key default gen_random_uuid(),
  nombre text not null
);

create table if not exists productos (
  id text primary key,
  empresa_id uuid references empresas(id) on delete cascade,
  nombre text not null,
  precio numeric not null,
  stock int not null default 0,
  created_at timestamp default now()
);

create table if not exists facturas (
  id text primary key,
  empresa_id uuid references empresas(id) on delete cascade,
  cliente_id text not null,
  items jsonb not null,
  impuestos numeric default 0,
  total numeric not null,
  acuse_dian jsonb,
  created_at timestamp default now()
);

create table if not exists plugins_catalogo (
  id text primary key,
  version text not null,
  descripcion text,
  requiere text[] default '{}'
);

create table if not exists plugins_activos (
  empresa_id uuid references empresas(id) on delete cascade,
  plugin_id text references plugins_catalogo(id) on delete cascade,
  activado boolean default true,
  primary key (empresa_id, plugin_id)
);
