# Disc Golf Bag Planner & Score Tracker

A mobile-first web app for planning which discs to bring to a course, scoring a
round hole by hole, and reviewing scoring stats over time. Data lives in a
Supabase (Postgres) database.

Anyone can create an account (email and password). A new account starts with an
empty bag and no rounds; everyone shares the same course and hole data.

## Features

| Tab | What it does |
|---|---|
| **Plan** | Search 99 Utah courses. A course page shows average, shortest and longest hole distances, a hole-by-hole distance profile, and your course notes. Pick discs (or tap **Suggest** / **Copy last bag**) and start a round. |
| **Play** | Score hole by hole with big +/− buttons. Shows a running total and score to par. Each hole saves as you go, so a round survives closing the browser. Tap any hole number to fix a score. |
| **Stats** | Rounds played, average score to par, best round, birdie / par / bogey rates, a trend chart, per-course averages, and every round's scorecard. Filter by course and by your last 5, 10, 20 or 50 rounds. |
| **Bag** | Your discs with flight numbers (speed / glide / turn / fade). Add or remove discs. |

## Running it

It's a static site with no build step: `index.html`, `styles.css`, `app.js` and
`config.js`. Serve the folder with any web server, for example:

```sh
python3 -m http.server 8000
# then open http://localhost:8000
```

Opening `index.html` directly from disk won't work, because browsers block
JavaScript modules on `file://` URLs.

It's published with GitHub Pages at
https://aaronmsmith722-alt.github.io/Disc-Golf/. On a phone, use the browser's
**Add to Home Screen** option to install it with its own icon; it then opens
full-screen like an app.

## Database

The full schema and sample data are in [`sql/schema.sql`](sql/schema.sql) and
[`sql/data.sql`](sql/data.sql). Run `schema.sql` first, then `data.sql`, in the
Supabase SQL editor. `schema.sql` drops and recreates every app table, so it also
rebuilds an existing project. `data.sql` assigns the personal sample rows to the
first account, so sign up in the app once before running it.

Eight tables: `courses`, `holes`, `disc_models`, `discs`, `rounds`,
`hole_scores`, `round_discs` and `course_notes`.

Added since the writeup:

- `courses.holes_count`: the listed number of holes, for courses that don't
  have hole-by-hole data yet.
- `disc_models`: brand, type and flight numbers (speed, glide, turn, fade) for
  each disc model. `discs` now just records who owns which model, so the model's
  facts are stored once (3NF).
- `rounds.user_id` and `discs.user_id`: the account that owns the row. Both
  default to the signed-in user.
- `course_notes`: each person's private notes on a course.
- `courses.year_established`: replaces the old free-text `user_notes` column.

The app reads its stats from views defined at the end of `schema.sql`. They calculate everything from
`hole_scores` and `holes` when queried, so no totals are stored.

Row Level Security is on for every table:

- **courses, holes**: anyone can read; nobody can change them from the app.
- **disc_models**: anyone can read; signed-in users can add a model that's missing.
- **rounds, discs, course_notes**: only the owner can read or change them.
- **hole_scores, round_discs**: allowed only when the round (and, for
  `round_discs`, the disc) belongs to the signed-in user.
