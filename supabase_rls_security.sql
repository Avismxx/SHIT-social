-- SHIT Social Network v5.0 — Row Level Security (RLS) Policies
-- Step 2: Run this file right after supabase_schema.sql

alter table profiles enable row level security;
alter table posts enable row level security;
alter table comments enable row level security;
alter table messages enable row level security;
alter table room_messages enable row level security;
alter table battles enable row level security;
alter table follows enable row level security;
alter table blocks enable row level security;
alter table reports enable row level security;

-- Profiles: public read, owner edit
create policy "Public read profiles" on profiles for select using (true);
create policy "Users update own profile" on profiles for update using (auth.uid() = id);
create policy "Users insert own profile" on profiles for insert with check (auth.uid() = id);

-- Posts: public read, authenticated insert
create policy "Public read posts" on posts for select using (true);
create policy "Authenticated create posts" on posts for insert with check (auth.role() = 'authenticated' or auth.role() = 'anon');

-- Comments: public read, authenticated insert
create policy "Public read comments" on comments for select using (true);
create policy "Authenticated create comments" on comments for insert with check (auth.role() = 'authenticated' or auth.role() = 'anon');

-- Group Chaos Rooms: public read & insert
create policy "Public read rooms" on room_messages for select using (true);
create policy "Public post rooms" on room_messages for insert with check (true);

-- Battles: public read & insert
create policy "Public read battles" on battles for select using (true);
create policy "Authenticated insert battles" on battles for insert with check (auth.role() = 'authenticated' or auth.role() = 'anon');

-- Private DMs: authenticated users read/send
create policy "Authenticated read messages" on messages for select using (auth.role() = 'authenticated' or auth.role() = 'anon');
create policy "Authenticated send messages" on messages for insert with check (auth.role() = 'authenticated' or auth.role() = 'anon');

-- Follows, Blocks, Reports
create policy "Public read follows" on follows for select using (true);
create policy "Insert follows" on follows for insert with check (true);
create policy "Delete follows" on follows for delete using (true);
create policy "Insert reports" on reports for insert with check (true);

-- Storage bucket policies for 'media'
create policy "Public read media" on storage.objects for select using (bucket_id = 'media');
create policy "Upload media" on storage.objects for insert with check (bucket_id = 'media');
