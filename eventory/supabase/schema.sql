create extension if not exists pgcrypto;

create table if not exists public.events (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null,
  event_date date not null,
  event_time text not null,
  venue text not null,
  city text not null default 'Bengaluru',
  price integer not null default 0 check (price >= 0),
  capacity integer not null check (capacity > 0),
  host text not null,
  description text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.tickets (
  id uuid primary key default gen_random_uuid(),
  ticket_code text not null unique,
  event_id uuid not null references public.events(id) on delete cascade,
  attendee_name text not null,
  attendee_email text not null,
  quantity integer not null check (quantity between 1 and 6),
  status text not null check (status in ('pending','paid','free')),
  payment_id text,
  checked_in boolean not null default false,
  checked_in_at timestamptz,
  created_at timestamptz not null default now()
);

create index if not exists tickets_event_id_idx on public.tickets(event_id);
create index if not exists tickets_email_idx on public.tickets(attendee_email);

-- Keep the service role key on the server only. Add row-level security before
-- exposing direct Supabase client access to public users.
