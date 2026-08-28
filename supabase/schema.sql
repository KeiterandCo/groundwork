-- Groundwork database schema
-- Run this in the Supabase SQL editor before starting the app.
-- Creates the profiles and log_entries tables with row-level security,
-- plus a trigger that creates a profile row on signup.

-- Profiles table
create table profiles (
  id uuid references auth.users on delete cascade primary key,
  name text,
  created_at timestamp with time zone default now()
);

-- RLS
alter table profiles enable row level security;
create policy "Users can view own profile" on profiles for select using (auth.uid() = id);
create policy "Users can update own profile" on profiles for update using (auth.uid() = id);

-- Auto-create profile on signup
create or replace function handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, name)
  values (new.id, new.raw_user_meta_data->>'name');
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure handle_new_user();

-- Log entries table
create table log_entries (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references profiles(id) on delete cascade not null,
  created_at timestamp with time zone default now(),
  session_date date not null,
  project_name text not null,
  model_used text,
  session_type text,
  what_got_stuck text not null,
  blocker_categories text[] default '{}',
  what_id_do_differently text,
  tools_used text[] default '{}',
  outcome text,
  notes text
);

-- RLS
alter table log_entries enable row level security;
create policy "Users can view own entries" on log_entries for select using (auth.uid() = user_id);
create policy "Users can insert own entries" on log_entries for insert with check (auth.uid() = user_id);
create policy "Users can update own entries" on log_entries for update using (auth.uid() = user_id);
create policy "Users can delete own entries" on log_entries for delete using (auth.uid() = user_id);
