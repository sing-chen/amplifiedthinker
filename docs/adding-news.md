# Adding news

How a story gets from a digest into the News page. Written 2026-08-26, when Phase 6 moved news out
of a JSON file and into the `news_stories` table.

> ## ⚠️ The one thing to know before anything else
>
> **Editing the file publishes nothing. Pushing publishes nothing.**
>
> `/news/` renders from the database. `content/news.json` is an *authoring input* — the only thing
> that reads it is `scripts/build-news-seed.mjs`. A story goes live when its **SQL is run against
> prod** (in the Supabase SQL editor, or by Claude through the Supabase connector), and at no other
> moment.
>
> ⚠️ **A run that stops before that looks completely successful**: green build, clean deploy, no
> story. No gate catches it — the three `prebuild` checks read skills, redirects and encoding, and
> none of them reads news or the database. Same shape as the `skills-catalogue.json` trap: a wrong
> answer that fails no test.

---

## Why it works this way

`news_stories` is admin-write. The policy requires `public.is_admin()`, and `is_admin` can only be
set where `auth.uid()` is null — which means the dashboard SQL editor. That leaves three routes in,
and two are closed:

| route | |
|---|---|
| the anon key | refused by RLS, correctly |
| `service_role` | **refused by us** — one line of it bypasses every policy in the schema, and Phase 6 settled that it gets no home in this project |
| the dashboard SQL editor | runs as the table owner. Paste the file by hand |
| the Supabase connector (`execute_sql`) | runs as your own Supabase login, not as the anon key or `service_role`, so it does not break the rule above. Claude can run the file for you, after you say yes |

So the product of this workflow is **generated SQL**, run by you in the editor or by Claude through
the connector. Nobody hand-writes rows; the generator does. It is the same arrangement the
migrations already use.

**This is an interim route with an end date.** Phase 7 ships an admin UI that writes to the table
directly, and retires both this workflow and `content/news.json`. See [the last section](#what-changes-when-phase-7-ships).

---

## Before you start

You need the Supabase dashboard open, and you need to know **which project** — see the table in
step 4. That is the only decision in this guide that is silently wrong in both directions.

Everything else is `npm` in the repo at `C:\dev\amplifiedthinker`.

---

## Step 1 — Curate

Run `/add-news` and paste the digest, or a URL. It parses the entries, shortlists, and shapes each
story into the file's schema. This half of the command was never about the file format and is
unchanged from before Phase 6.

It starts by running `npm run pull:news`, which lists prod rows missing from `content/news.json` so the
file is current before anything is authored against it (see the drift note near the end of this page).

### The digest also writes a file

Since 2026-11-19 every run of the daily digest scheduled task also writes
`news-digests/<YYYY-MM-DD>.json` in the owner's Drive folder, next to the readable digest. It holds
the same stories, already in the shape `content/news.json` wants. The IC line is `implications`, and
the tags are the site's five rather than the digest's own seven, which `/add-news` used to drop
silently. Check a file, or a whole folder, with:

```bash
npm run verify:digest -- "<path to news-digests>"
```

A run that found nothing still writes a file with an empty `stories` list, so a **missing** day means
the run did not happen. Neighbouring days repeat URLs because each run looks back 7 days, and the
check reports how many. The files stay out of this repo on purpose: they are uncurated third-party
summaries and the repo is public. Writing a file publishes nothing, the same as everything else on
this page before step 5.

### The twice-weekly prep does steps 1 and 1a for you

Every Monday and Thursday at about 07:30 the `weekly-news-prep` scheduled task runs (Mondays only
until 2026-11-27, when Thursday was added so stories reach the site sooner):

```bash
npm run news:candidates -- "<path to news-digests>" --check-urls --json "<path to news-prep>/<date>.json"
```

That takes the last 7 days of digest files, keeps each story once, removes anything already published
(checked against `content/news.json` **and** prod), and flags headlines that look like an earlier
story or another candidate. The task then does the parts a script cannot:
- re-opens links that refused a script
- looks for the original publisher when the source is coverage of someone else's work
- decides each look-alike flag
- recommends keep or skip
- leaves out stories you turned down in an earlier run

Because each run reads 7 days, consecutive runs overlap. A story you were offered and didn't choose is
not offered again. A story from a run you never answered is offered again, marked as such. That
relies on each run recording your choice in its report as `Published <date>: <numbers>` or
`Owner chose none`.

It writes `news-prep/<date>.md` beside the digests, sends a notification and stops. If the database
could not be read, the report says **PROD NOT CHECKED** rather than reporting no duplicates.

### Since 2026-12-14 its recommendation publishes itself at 12:00

The owner decided this after four weeks. From 23 Nov to 14 Dec, six runs put 36 stories live, and
in all six the owner published exactly what the prep recommended. The one fault that reached the
site was in a summary: on 30 Nov two summaries were corrected 18 minutes after going live (`35ddc14`),
one because it overstated a finding.

How it works:

1. **07:30, `weekly-news-prep`.** It works as described above, then writes one more line into its
   report: `Auto-publish at 12:00: <numbers>`, with any replacement links. The notification says
   which stories go live at noon.
2. **Before 12:00, you can reply in that run** with different numbers, `none`, or `hold`. It records
   the reply in the report first (`Owner choice …`, `Owner chose none`, `Owner: hold`). Choosing
   numbers publishes them straight away, and that reply counts as the yes.
3. **12:00, `news-auto-publish`.** It stops if today's report is missing, already has an owner line
   or a `Published` line, or says `none`. Otherwise it writes `Auto-publish started` into the report,
   so a late reply is not acted on twice. Then it:
   - checks the repo is clean on `main` and pulls
   - checks every story against its source page. A figure the source states differently is
     corrected. A claim the source does not support, or a page that cannot be read, drops that
     story. Nothing is reworded. This check is aimed at the 30 Nov fault.
   - follows `/add-news` from Step 0
   - writes to prod through the Supabase connector without asking
   - commits and pushes exactly `content/news.json` and the seed SQL
   - runs `verify:news-live`

   Only after `LIVE:` does it write `Published <date>: <numbers>`, which is the line the next prep
   reads to know what was turned down. Every outcome sends a notification, including "nothing
   published".

⚠️ **The standing approval is narrow, and it belongs to these two tasks only.** It covers the batch's
prod insert, and committing and pushing those two files to `main`. It does not cover:
- deletes, archives or merges
- a Featured pin
- `pull:news --write`
- any other file
- an interactive `/add-news` run, which still asks before every prod write and every commit

⚠️ **A missed noon run publishes nothing, and that is by design.** If the app is closed at 12:00 and
the task runs late on another day, it finds no report for that day and stops. The next prep offers
those stories again, because the earlier report has no `Published` line.

**Ask for a shortlist rather than accepting all of them.** Most stories in a digest are worth
reading once; the News page is for the ones worth more than that.

### The duplicate check, in both directions

⚠️ **Do not skip this, and do not limit it to the last fortnight.** On 2026-08-26 a database-side
check found **two source URLs each published twice** — the Kyndryl People Readiness Report on 22 July
and again on 10 August, and a CNBC piece on AI-layoff reversals on 6 July and again on 6 August.
Both re-publications were **19 and 31 days** after the original, so the old two-week window could not
have seen either. A story worth covering is worth re-covering when it resurfaces, which is exactly
why the gap is usually *longer* than a short window.

Then check the database, which the file cannot tell you about:

```bash
npm run verify:news-dupes -- prod
```

It reads `news_stories` with the anon key — no new credential, since published stories are already
readable — and never writes. It reports one URL under two stories, a story in the file already live
under a different slug, and rows in the database that are not in the file at all.

⚠️ **The database will not catch a duplicate on its own.** The load ends `on conflict (slug) do
update`, so the same story re-added under its **original** headline silently *overwrites* the live
row, and re-added under a **reworded** headline gets a different slug and inserts a *second* one.
Neither raises anything. A duplicate story is not a duplicate slug.

---

## Step 2 — Write into `content/news.json`

Append the new stories to their date group, or add a new `{ "date": ..., "stories": [...] }` group.

> ### ⚠️ Never reorder or remove a story inside an existing date group
>
> `legacy_id` is `<date>-<array index>`, and it is what the `/news.html?story=` redirect resolves for
> **every link shared before Phase 6**. Array position is a published identifier here, not a detail
> of formatting.
>
> **Appending to the end of a group is safe.** Inserting in the middle silently repoints every
> previously shared link for that day at a **different story**, and nothing reports it.
>
> To withdraw or merge a story, see [Merging duplicates](#merging-duplicates) — it is never a
> deletion.

⚠️ **Write it with `python` or `node`, never PowerShell.** `Get-Content`/`Set-Content` and
`ConvertTo-Json` re-encode UTF-8 as CP1252 — that is how 39 mojibake characters reached `main` and
sat there for days, valid JSON with the right entry count and every check green. `npm run
verify:encoding` is a `prebuild` gate and will fail the build, but only after the damage is written.

---

## Step 3 — Check what you wrote

Dry run first. It validates the **whole file**, not just today's stories:

```bash
npm run build:news-seed
```

Three things to read in the output before going further:

1. **The story count went up** by what you added.
2. **No problems reported** — slug collisions, `legacy_id` collisions, a title that slugifies to
   nothing, more than one Featured story.
3. **The non-ASCII samples read as real text**, not as `Brené`.

Nothing is written by a dry run.

---

## Step 4 — Generate the SQL

```bash
npm run build:news-seed -- --only 2026-08-27 --write
```

That writes `supabase/seed/news_add_2026-08-27.sql`.

> ### ⚠️ Use `--only`, never a bare `--write`
>
> A bare `--write` regenerates the **whole** seed. That is right for a first load and wrong for
> every run after it: once the Phase 7 admin UI is editing stories directly, a full regeneration
> would overwrite every one of those edits **and report success**, because the statement is
> idempotent on `slug`.
>
> `--only` can only touch rows you just authored.

A `--only` date that matches nothing **exits non-zero** rather than emitting an empty file — SQL that
runs and publishes nothing is the exact failure this workflow is arranged around.

---

## Step 5 — Run it

Either open the **Supabase SQL editor**, paste the generated file and run it, or let Claude run it
through the Supabase connector.

Through the connector, Claude finds the prod project by matching its ref to the `prod` URL in
`public/supabase-client.js`, tells you the project and the row count, and **waits for your yes**
before writing to the live database. Each batch is asked afresh. It then runs its own checks, because
the connector's empty `[]` result proves nothing: the row count for the dates, at most one pinned
row, and the non-ASCII titles reading as real text. If the connector is unavailable, it falls back to
handing you the file. First used on 2026-10-27.

> ### ⚠️ Which project depends on whether Phase 6 has merged
>
> Getting this wrong is silent in both directions. Check with `git log origin/main --oneline -1` if
> you are not sure.
>
> | when | where the SQL goes | why |
> |---|---|---|
> | **Before the Phase 6 merge** | **dev**, and nowhere else | Prod's `news_stories` is empty by design. ⚠️ **Prod needs no dashboard step at all in this window** — the story is already in `content/news.json`, so the go-live seed picks it up on its own |
> | **After the merge** | **prod** — and dev too, if you want them to match | Prod is the live site. This is the steady state |
>
> ⚠️ Do not run a partial against prod before the merge *and* let the go-live seed run. Both are
> idempotent so nothing breaks and nothing warns — but the day's stories then exist because of a step
> nobody recorded, and the go-live row count will not be the number that was predicted.

---

## Step 6 — Verify

⚠️ **Do not check `count(*)`.** A total of 81 is satisfied by 81 rows in *any* status, so it reads
as a pass on a load that silently published rows meant to be archived. Check the **split**:

```bash
npm run verify:news-dupes -- prod
```

Expect the row count, the published/archived split, `matches` against the file, and no findings. It
also confirms every archived row points at a story that is actually published.

If you would rather see it in the dashboard, the generated file carries the queries at its foot. The
load-bearing one is:

```sql
select status, count(*) from public.news_stories group by status order by status;
```

Then prove the day's stories are actually on the site:

```bash
npm run verify:news-live -- <YYYY-MM-DD> [<YYYY-MM-DD> ...]
```

For every story the file holds under those dates it finds the prod row (published, same title), then
fetches `/news/<slug>` on the production origin and checks the status, the `<title>` and the
canonical link, and that the slug appears on `/news/`, in `/sitemap.xml` and in
`/api/search-index.json`. The pages are server-rendered, so this passes the moment the SQL has run.
No deploy is needed.

- **`NOT IN PROD`** means the SQL never ran on prod, or ran on dev instead. Writing the file is not
  publishing.
- **"prod has this story under a different title"** means the file and the table disagree. Usually
  that is an edit made after the SQL ran, or an encoding fault on one side.
- **`CONTROL FAILED`** means a slug that cannot exist did not return 404, so a 200 would prove
  nothing. The run stops instead of reporting success.

First run 2026-11-19, on the four stories for 12–17 Nov.

**And look at the page.** Automated checks are necessary and never sufficient for anything visual.

---

## Step 7 — Commit

⚠️ **`deploy.bat` will refuse this commit**, and that is the guard working rather than a fault.
It rejects a dirty tree outside `public/`/`docs/`, and both `content/news.json` and the generated
SQL are outside it. Commit with `git` directly.

Nothing about the commit affects what the site serves. **The deploy is incidental; step 5 was the
publication.**

---

## Merging duplicates

When the same story has been published twice, merge rather than delete.

1. **Fold the content** — summary, implications, tags — into the **earlier** publication.
2. ⚠️ **Leave both titles alone.** The slug is derived from the title and the load is idempotent on
   **slug**, so retitling does not update the row — it **inserts a second one** under a new slug and
   leaves the original published. A cosmetic rewrite manufactures the exact duplicate you are
   removing.
3. **Mark the later entry** `"status": "archived"` and `"mergedInto": "<slug of the survivor>"`.
   Leave it exactly where it is in the array.
4. Regenerate and load.

The archived row keeps its `legacy_id`, so `/news.html?story=<that id>` still resolves — it **301s to
the story it was merged into**. That is what `merged_into` is for, and why withdrawal is a status
flag rather than a `DELETE`.

The generator refuses a `mergedInto` that is not a published slug, and refuses a row that is archived
*and* Featured — that combination satisfies the single-Featured index while being invisible.

---

## Setting the Featured story

⚠️ **"Featured" is the editorial pin and it is not a reader's pin.** `news_stories.pinned` is one,
site-wide, admin-set. `user_news.pinned` is one per reader, private, set by them. They render in the
same list wearing the same icon, which is exactly where they get conflated. This workflow sets only
the first.

Set `"pinned": true` on the chosen story and remove it from whichever story had it, then
**regenerate** — the generator emits the `set pinned = false` that clears the old one. Hand-writing
an `update` instead hits `news_stories_single_pinned_idx` and rolls the whole load back, with an
error naming an index rather than the problem.

---

## When it goes wrong

| what you see | what it means |
|---|---|
| `--only matched no stories` | A typo in the date. The message lists the most recent dates in the file |
| `column news_stories.merged_into does not exist` | That project has not had migration `20260826180000` applied |
| `there is no unique or exclusion constraint matching the ON CONFLICT specification` | Something is upserting against a **partial** index. Postgres can only infer one for `ON CONFLICT` if the statement carries the index's own `WHERE`, and PostgREST does not emit one |
| A duplicate key error naming `news_stories_single_pinned_idx` | Two Featured stories. Regenerate rather than hand-editing the SQL |
| The build fails on `verify:encoding` | Something re-encoded a file. `npm run fix:encoding` repairs it |
| Everything green, story not on the site | **Step 5 did not happen.** This is the default failure of this workflow |

---

## What changes when Phase 7 ships

The admin UI writes to `news_stories` directly. At that point:

- **`content/news.json` stops being the source of truth** and becomes a frozen historical copy.
- ⚠️ **A bare `npm run build:news-seed -- --write` becomes destructive** — it would overwrite every
  story edited in the admin UI and report success.
- The file-based duplicate check **goes blind** to anything added through the UI.
  `npm run verify:news-dupes` keeps working, because it reads the table.

That drift is detectable: `verify:news-dupes` reports rows in the database that are not in the file,
which is exactly the signal that this workflow has been superseded.

Until then, `npm run pull:news` closes that drift: it lists the prod rows missing from the file and,
with `--write`, appends each at the `<date>-<index>` it already holds. It only appends, never shifts a
position, and reports a conflict instead of guessing. Run it **before** authoring a day, because a
story added outside the file can occupy the index a new one needs: on 2026-10-01 a live HBR story held
`2026-09-21-0` and the first load of a new story failed on `news_stories_legacy_id_key`.
