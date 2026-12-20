-- نجوم شات: الجداول الأساسية
-- الصق ده كله في Supabase → SQL Editor → Run

create table if not exists public.rooms (
  id         text primary key,
  name       text not null,
  official   boolean default false,
  created_at timestamptz default now()
);

create table if not exists public.messages (
  id         bigserial primary key,
  room_id    text not null,
  who        text not null,
  body       text,
  kind       text default 'text',   -- text | gif | img | stk
  payload    text,                  -- لينك الصورة/الجيف أو رقم الرسالة المتحركة
  reply_who  text,
  reply_body text,
  pm         boolean default false,
  created_at timestamptz default now()
);

create index if not exists messages_room_idx on public.messages (room_id, created_at);

alter table public.rooms    enable row level security;
alter table public.messages enable row level security;

drop policy if exists rooms_read  on public.rooms;
drop policy if exists rooms_write on public.rooms;
create policy rooms_read  on public.rooms for select using (true);
create policy rooms_write on public.rooms for insert with check (true);

drop policy if exists msg_read  on public.messages;
drop policy if exists msg_write on public.messages;
create policy msg_read  on public.messages for select using (true);
create policy msg_write on public.messages for insert with check (true);

alter publication supabase_realtime add table public.messages;
