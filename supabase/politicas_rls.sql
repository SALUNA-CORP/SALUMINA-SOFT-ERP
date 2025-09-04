alter table productos enable row level security;
create policy "empresa_scope_productos"
on productos for all
using (auth.jwt() ->> 'empresa_id' = empresa_id::text);
