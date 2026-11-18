-- =====================================================================
-- Disc Golf Bag Planner & Score Tracker: schema (Phase 3)
--
-- Run this first, then data.sql. It drops and recreates every app table,
-- so it works on a fresh Supabase project or to rebuild an existing one.
-- Supabase supplies auth.users and auth.uid() (accounts and the signed-in user).
-- =====================================================================

begin;

drop view if exists public.course_layout_stats, public.round_summary, public.score_details,
                    public.round_scoring, public.scoring_rates;
drop table if exists public.course_notes, public.round_discs, public.hole_scores, public.rounds,
                     public.discs, public.disc_models, public.holes, public.courses cascade;

-- ---------------------------------------------------------------------
-- Shared reference data: everyone sees the same courses, holes and disc models
-- ---------------------------------------------------------------------

create table public.courses (
  course_id        integer generated always as identity primary key,
  course_name      text    not null,
  city             text    not null,
  year_established integer check (year_established between 1970 and 2100),   -- unknown for some courses
  holes_count      integer not null check (holes_count between 1 and 27),    -- listed hole count, even before hole-by-hole data exists
  constraint uq_courses_name_city unique (course_name, city)
);

create table public.holes (
  hole_id       integer generated always as identity primary key,
  course_id     integer not null references public.courses (course_id) on delete cascade,
  hole_number   integer not null check (hole_number between 1 and 27),
  par           integer not null check (par between 2 and 6),
  distance_feet integer not null check (distance_feet > 0),
  constraint uq_holes_course_number unique (course_id, hole_number),
  constraint uq_holes_id_course     unique (hole_id, course_id)          -- target for the composite FK from hole_scores
);

-- A disc model's brand, type and flight numbers are the same for every copy of it,
-- so they live here once instead of on every disc someone owns.
create table public.disc_models (
  model_id   integer generated always as identity primary key,
  brand      text    not null,
  model_name text    not null,
  category   text    not null check (category in ('Distance Driver', 'Fairway Driver', 'Midrange', 'Putter')),
  speed      integer not null check (speed between 1 and 14),
  glide      numeric(3,1) check (glide between 1 and 7),     -- optional: a user may add a model without full flight numbers
  turn       numeric(3,1) check (turn between -5 and 1),
  fade       numeric(3,1) check (fade between 0 and 5),
  constraint uq_disc_models_brand_name unique (brand, model_name)
);

-- ---------------------------------------------------------------------
-- Personal data: each row belongs to one account
-- ---------------------------------------------------------------------

-- A disc someone owns. No unique (user_id, model_id): people often carry two of the same model.
create table public.discs (
  disc_id  integer generated always as identity primary key,
  user_id  uuid    not null default auth.uid() references auth.users (id) on delete cascade,
  model_id integer not null references public.disc_models (model_id) on delete restrict
);
create index discs_user_id_idx on public.discs (user_id);

create table public.rounds (
  round_id    integer generated always as identity primary key,
  user_id     uuid    not null default auth.uid() references auth.users (id) on delete cascade,
  course_id   integer not null references public.courses (course_id) on delete restrict,
  round_date  date    not null default current_date,
  round_notes text,
  constraint uq_rounds_id_course unique (round_id, course_id)        -- target for the composite FK from hole_scores
);
create index rounds_user_id_idx on public.rounds (user_id);

-- One row per hole played in a round. course_id appears in both composite FKs,
-- so Postgres rejects a score whose hole is on a different course than the round.
create table public.hole_scores (
  hole_score_id integer generated always as identity primary key,
  round_id      integer not null,
  hole_id       integer not null,
  course_id     integer not null,
  strokes       integer not null check (strokes > 0),
  constraint uq_hole_scores_round_hole unique (round_id, hole_id),   -- a hole can't be scored twice in one round
  constraint fk_hole_scores_round foreign key (round_id, course_id)
    references public.rounds (round_id, course_id) on delete cascade,
  constraint fk_hole_scores_hole foreign key (hole_id, course_id)
    references public.holes (hole_id, course_id) on delete restrict
);

-- Which discs were in the bag for a round (junction table for rounds <-> discs).
-- A disc with bag history can't be deleted, but the check waits until commit so that
-- deleting an account (which removes its rounds and discs together) isn't blocked.
create table public.round_discs (
  round_id integer not null references public.rounds (round_id) on delete cascade,
  disc_id  integer not null references public.discs (disc_id) on delete no action deferrable initially deferred,
  primary key (round_id, disc_id)
);
create index round_discs_disc_id_idx on public.round_discs (disc_id);

-- Each person's private notes on a course.
create table public.course_notes (
  user_id    uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  course_id  integer     not null references public.courses (course_id) on delete cascade,
  notes      text,
  updated_at timestamptz not null default now(),
  primary key (user_id, course_id)
);

-- ---------------------------------------------------------------------
-- Row Level Security: people only see and change their own data
-- ---------------------------------------------------------------------

alter table public.courses      enable row level security;
alter table public.holes        enable row level security;
alter table public.disc_models  enable row level security;
alter table public.discs        enable row level security;
alter table public.rounds       enable row level security;
alter table public.hole_scores  enable row level security;
alter table public.round_discs  enable row level security;
alter table public.course_notes enable row level security;

-- Shared tables: readable by everyone; courses and holes can't be changed from the app.
create policy "Anyone can read courses"     on public.courses     for select to anon, authenticated using (true);
create policy "Anyone can read holes"       on public.holes       for select to anon, authenticated using (true);
create policy "Anyone can read disc models" on public.disc_models for select to anon, authenticated using (true);
create policy "Signed-in users can add disc models" on public.disc_models for insert to authenticated with check (true);

-- Owned tables: the row's user_id must be the signed-in user.
create policy "Read own discs"   on public.discs for select to authenticated using (user_id = (select auth.uid()));
create policy "Add own discs"    on public.discs for insert to authenticated with check (user_id = (select auth.uid()));
create policy "Edit own discs"   on public.discs for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "Delete own discs" on public.discs for delete to authenticated using (user_id = (select auth.uid()));

create policy "Read own rounds"   on public.rounds for select to authenticated using (user_id = (select auth.uid()));
create policy "Add own rounds"    on public.rounds for insert to authenticated with check (user_id = (select auth.uid()));
create policy "Edit own rounds"   on public.rounds for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "Delete own rounds" on public.rounds for delete to authenticated using (user_id = (select auth.uid()));

create policy "Read own notes"   on public.course_notes for select to authenticated using (user_id = (select auth.uid()));
create policy "Add own notes"    on public.course_notes for insert to authenticated with check (user_id = (select auth.uid()));
create policy "Edit own notes"   on public.course_notes for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "Delete own notes" on public.course_notes for delete to authenticated using (user_id = (select auth.uid()));

-- Scores belong to a round, so ownership comes from the round.
create policy "Read scores on own rounds" on public.hole_scores for select to authenticated
  using (exists (select 1 from public.rounds r where r.round_id = hole_scores.round_id and r.user_id = (select auth.uid())));
create policy "Add scores to own rounds" on public.hole_scores for insert to authenticated
  with check (exists (select 1 from public.rounds r where r.round_id = hole_scores.round_id and r.user_id = (select auth.uid())));
create policy "Edit scores on own rounds" on public.hole_scores for update to authenticated
  using (exists (select 1 from public.rounds r where r.round_id = hole_scores.round_id and r.user_id = (select auth.uid())))
  with check (exists (select 1 from public.rounds r where r.round_id = hole_scores.round_id and r.user_id = (select auth.uid())));
create policy "Delete scores on own rounds" on public.hole_scores for delete to authenticated
  using (exists (select 1 from public.rounds r where r.round_id = hole_scores.round_id and r.user_id = (select auth.uid())));

-- A round's bag: both the round and the disc must be yours.
create policy "Read own round bags" on public.round_discs for select to authenticated
  using (exists (select 1 from public.rounds r where r.round_id = round_discs.round_id and r.user_id = (select auth.uid())));
create policy "Add to own round bags" on public.round_discs for insert to authenticated
  with check (exists (select 1 from public.rounds r where r.round_id = round_discs.round_id and r.user_id = (select auth.uid()))
          and exists (select 1 from public.discs d where d.disc_id = round_discs.disc_id and d.user_id = (select auth.uid())));
create policy "Remove from own round bags" on public.round_discs for delete to authenticated
  using (exists (select 1 from public.rounds r where r.round_id = round_discs.round_id and r.user_id = (select auth.uid())));

-- ---------------------------------------------------------------------
-- Views: every stat is calculated from hole_scores and holes when queried;
-- no totals are stored. security_invoker applies each table's RLS to the view.
-- ---------------------------------------------------------------------

-- Layout metrics per course (Plan Your Bag)
create view public.course_layout_stats with (security_invoker = true) as
select c.course_id, c.course_name, c.city, c.year_established, c.holes_count,
       count(h.hole_id)::int              as mapped_holes,
       sum(h.par)::int                    as total_par,
       sum(h.distance_feet)::int          as total_feet,
       round(avg(h.distance_feet))::int   as avg_feet,
       min(h.distance_feet)               as min_feet,
       max(h.distance_feet)               as max_feet
from public.courses c
left join public.holes h on h.course_id = c.course_id
group by c.course_id;

-- One row per round with its totals; is_complete is true when every hole on the course was scored
create view public.round_summary with (security_invoker = true) as
select r.round_id, r.course_id, c.course_name, r.round_date, r.round_notes,
       (select count(*) from public.holes h2 where h2.course_id = r.course_id)::int as course_holes,
       count(hs.hole_score_id)::int              as holes_played,
       coalesce(sum(hs.strokes), 0)::int         as strokes,
       coalesce(sum(h.par), 0)::int              as par,
       coalesce(sum(hs.strokes - h.par), 0)::int as score_to_par,
       count(hs.hole_score_id) = (select count(*) from public.holes h3 where h3.course_id = r.course_id) as is_complete
from public.rounds r
join public.courses c on c.course_id = r.course_id
left join public.hole_scores hs on hs.round_id = r.round_id
left join public.holes h on h.hole_id = hs.hole_id
group by r.round_id, c.course_name;

-- Every scored hole with its par (round scorecards)
create view public.score_details with (security_invoker = true) as
select hs.hole_score_id, hs.round_id, hs.course_id, r.round_date, h.hole_number, h.par,
       h.distance_feet, hs.strokes, hs.strokes - h.par as to_par
from public.hole_scores hs
join public.holes h on h.hole_id = hs.hole_id
join public.rounds r on r.round_id = hs.round_id;

-- Score-type counts per round (birdie / par / bogey rates, filterable to the last N rounds)
create view public.round_scoring with (security_invoker = true) as
select hs.round_id, hs.course_id,
       count(*)::int                                          as holes_played,
       count(*) filter (where hs.strokes <= h.par - 2)::int  as eagles,
       count(*) filter (where hs.strokes =  h.par - 1)::int  as birdies,
       count(*) filter (where hs.strokes =  h.par)::int      as pars,
       count(*) filter (where hs.strokes =  h.par + 1)::int  as bogeys,
       count(*) filter (where hs.strokes >= h.par + 2)::int  as doubles
from public.hole_scores hs
join public.holes h on h.hole_id = hs.hole_id
group by hs.round_id, hs.course_id;

-- Let the app ask the API for avg / sum / min / count. PostgREST turns those requests
-- into SQL aggregates, so the Stats tab's averages are calculated by the database.
alter role authenticator set pgrst.db_aggregates_enabled = 'true';
notify pgrst, 'reload config';

commit;
