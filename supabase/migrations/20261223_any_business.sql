-- Any business type, order records, report tracking, five-email sequences.
alter table cited.audits drop constraint if exists audits_vertical_check;
alter table cited.audits add constraint audits_vertical_check check (vertical in ('cpa','tax_prep','jeweler','local'));
alter table cited.audits alter column vertical drop default;
alter table cited.audits add column if not exists category text, add column if not exists offer text,
  add column if not exists delivering_at timestamptz, add column if not exists delivered_at timestamptz;
alter table cited.audits add constraint audits_local_needs_category check (vertical <> 'local' or category is not null);
alter table cited.prospects alter column vertical set default 'local';
alter table cited.prospects add column if not exists category text, add column if not exists sequence jsonb,
  add column if not exists touch int not null default 0, add column if not exists next_touch_at timestamptz, add column if not exists phone text;
create table if not exists cited.categories (slug text primary key, singular text not null, customer text not null, questions jsonb not null, created_at timestamptz not null default now());
create table if not exists cited.orders (session_id text primary key, audit_id uuid not null references cited.audits(id), offer text not null, amount_cents int not null, email text, created_at timestamptz not null default now());
create index if not exists events_audit_at on cited.events (audit_id, at);
alter table cited.categories enable row level security;
alter table cited.orders enable row level security;
alter table cited.email_body_backup_20261029 enable row level security;
insert into cited.config (key, value) values ('sprint_cents','199700') on conflict (key) do nothing;
