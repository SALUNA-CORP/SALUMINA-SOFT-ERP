create extension if not exists vector;

create table if not exists docs_embeddings (
  id uuid primary key default gen_random_uuid(),
  empresa_id uuid references empresas(id) on delete cascade,
  texto text not null,
  metadata jsonb default '{}'::jsonb,
  embedding vector(1536),
  created_at timestamp default now()
);

create index if not exists docs_embeddings_ivf
on docs_embeddings using ivfflat (embedding vector_cosine_ops);

alter table docs_embeddings enable row level security;
create policy "empresa_scope_docs_embeddings"
on docs_embeddings for all
using (auth.jwt() ->> 'empresa_id' = empresa_id::text);
