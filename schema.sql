-- 在你的 Supabase 项目 → SQL Editor 里整段粘贴执行即可（只需执行一次）
create table if not exists notes_tasks (
  id text primary key,
  space text not null,
  updated_at bigint not null,
  data jsonb not null
);

alter table notes_tasks enable row level security;

drop policy if exists anon_all on notes_tasks;
create policy anon_all on notes_tasks for all to anon using (true) with check (true);
