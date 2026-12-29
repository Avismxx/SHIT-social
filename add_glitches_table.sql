create table if not exists glitches (
  id uuid default gen_random_uuid() primary key,
  author_handle text not null,
  body text default '',
  bg text default 'linear-gradient(135deg,#b8ff00,#00f0ff)',
  media_url text default '',
  created_at timestamptz default now()
);
alter table glitches enable row level security;
create policy "Public read glitches" on glitches for select using (true);
create policy "Public insert glitches" on glitches for insert with check (true);
alter publication supabase_realtime add table glitches;
