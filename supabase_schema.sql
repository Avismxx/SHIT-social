-- SHIT Social Network v5.0 — Complete Postgres Schema & Storage Setup
-- Step 1: Run this file first in Supabase -> SQL Editor -> New Query -> Run

create table if not exists profiles (
  id uuid references auth.users on delete cascade primary key,
  handle text unique not null,
  display_name text not null,
  bio text default '',
  region text default 'DESI',
  photo_url text default '',
  followers_count int default 0,
  verified boolean default false,
  created_at timestamptz default now()
);

create table if not exists posts (
  id uuid default gen_random_uuid() primary key,
  author_handle text not null,
  type text default 'post',
  region text default 'DESI',
  body text default '',
  media_url text default '',
  media_type text default 'image',
  music_json jsonb,
  tags text[] default '{}',
  peaks_count int default 0,
  ratios_count int default 0,
  created_at timestamptz default now()
);

create table if not exists comments (
  id uuid default gen_random_uuid() primary key,
  post_id uuid references posts on delete cascade,
  author_handle text not null,
  body text not null,
  likes_count int default 0,
  created_at timestamptz default now()
);

create table if not exists messages (
  id uuid default gen_random_uuid() primary key,
  sender_handle text not null,
  receiver_handle text not null,
  body text not null,
  created_at timestamptz default now()
);

create table if not exists room_messages (
  id uuid default gen_random_uuid() primary key,
  room_name text not null,
  sender_handle text not null,
  body text not null,
  created_at timestamptz default now()
);

create table if not exists battles (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  side_a text not null,
  side_b text not null,
  votes_a int default 0,
  votes_b int default 0,
  created_at timestamptz default now()
);

create table if not exists follows (
  follower_handle text not null,
  following_handle text not null,
  created_at timestamptz default now(),
  primary key (follower_handle, following_handle)
);

create table if not exists blocks (
  blocker_handle text not null,
  blocked_handle text not null,
  created_at timestamptz default now(),
  primary key (blocker_handle, blocked_handle)
);

create table if not exists reports (
  id uuid default gen_random_uuid() primary key,
  reporter_handle text not null,
  target_type text not null,
  target_id text not null,
  reason text not null,
  notes text default '',
  created_at timestamptz default now()
);

-- Create public media storage bucket for photos, PFP, clips & voice notes
insert into storage.buckets (id, name, public)
values ('media', 'media', true)
on conflict (id) do nothing;

-- Enable live Realtime sync
alter publication supabase_realtime add table posts;
alter publication supabase_realtime add table messages;
alter publication supabase_realtime add table room_messages;
