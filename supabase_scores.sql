-- 순위표(scores) 테이블 생성
create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null,
  score integer not null,
  speed integer not null,
  acc integer not null,
  at timestamptz not null default now()
);

-- RLS(Row Level Security) 활성화
alter table public.scores enable row level security;

-- 누구나 읽기(SELECT) 가능
create policy "Anyone can read scores"
  on public.scores
  for select
  to anon, authenticated
  using (true);

-- 누구나 새 점수 추가(INSERT)만 가능 (수정/삭제 불가)
create policy "Anyone can insert scores"
  on public.scores
  for insert
  to anon, authenticated
  with check (true);

-- anon 역할에 조회 및 추가 권한 부여
grant usage on schema public to anon;
grant select, insert on table public.scores to anon;
