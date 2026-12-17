-- PARTIAL load for public.news_stories, GENERATED from content/news.json.
--
--   npm run build:news-seed -- --only 2026-12-14 --only 2026-12-15 --write
--
-- ⚠️ DO NOT HAND-EDIT. Regenerate instead; this file is an output.
--
-- Run it in the Supabase SQL editor, which executes as the table owner. The
-- anon key is refused by RLS (correctly) and `service_role` is deliberately
-- unavailable to this project — see the header of scripts/build-news-seed.mjs.
--
-- ⚠️ IDEMPOTENT ON `slug`: re-running updates in place instead of duplicating.
-- `slug` is the immutable public identifier from here on; `legacy_id` is the
-- OLD positional `<date>-<index>` form that shared links still point at, and it
-- is what the 301 endpoint resolves.
--
-- Generated from 2 stories for 2026-12-14, 2026-12-15, out of 166 in the file.
--
-- ⚠️ PARTIAL. This touches ONLY the rows listed below. It is not a
-- replacement for supabase/seed/news_seed.sql and does not reconcile
-- anything it omits.

insert into public.news_stories
  (slug, legacy_id, story_date, sort_order, title, source, url, summary, implications, tags, pinned, status)
values
  ('2026-12-15-moral-defensiveness-a-44-country-study-separates-holding', '2026-12-15-0', '2026-12-15'::date, 0, '‘Moral defensiveness’: a 44-country study separates holding strong views from feeling threatened by disagreement', 'The University of Queensland (UQ News)', 'https://link.springer.com/article/10.1038/s44271-026-00546-0', 'Kelly Kirkland and colleagues developed a measure of “moral defensiveness”, the tendency to feel personally threatened when others disagree, and tested it on more than 10,000 people in 44 countries (Communications Psychology). People who scored high were less willing to work alongside or help someone who disagrees, and more likely to gossip about them or avoid them. The researchers say this is different from caring deeply about an issue, and scores were higher on average in countries with lower food security, shorter life expectancy and weaker democratic institutions. The highest averages were in China, India and the UAE, the lowest in Ireland, Japan and Norway.', 'The next time a colleague’s view gets under your skin, ask whether you disagree with the idea or feel threatened by it. You can keep a strong conviction and still hear someone out, and the ability to work with people you disagree with is worth building on purpose, especially when things feel uncertain.', ARRAY['skills development', 'leadership and culture', 'research and insights']::text[], false, 'published'),
  ('2026-12-14-tired-spending-more-time-than-usual-with-people-youre-close', '2026-12-14-0', '2026-12-14'::date, 0, 'Tired? Spending more time than usual with people you’re close to cuts fatigue today and tomorrow', 'University of Kansas (KU News)', 'https://doi.org/10.1037/emo0001769', 'In a 21-day diary study published in Emotion, Jeffrey Hall and colleagues found that on days when people spent more time than their own average in person with family or close friends, they felt more vital and less tired, both that day and the next. Time with weaker ties helped less, and online or social-media contact did not help. The effect held for introverts and extroverts alike.', 'Being too tired is the most common reason to cancel plans, but this suggests it is the wrong call. On a draining week, treat a coffee or meal with someone you’re close to as recovery, not as one more task, and notice that online contact does not do the same job.', ARRAY['leadership and culture', 'research and insights']::text[], false, 'published')
on conflict (slug) do update set
  legacy_id    = excluded.legacy_id,
  story_date   = excluded.story_date,
  sort_order   = excluded.sort_order,
  title        = excluded.title,
  source       = excluded.source,
  url          = excluded.url,
  summary      = excluded.summary,
  implications = excluded.implications,
  tags         = excluded.tags,
  pinned       = excluded.pinned,
  status       = excluded.status;

-- Nothing in this batch is merged away; clear any pointer left by a
-- previous run so the file stays the source of truth.
update public.news_stories set merged_into = null
 where slug in ('2026-12-15-moral-defensiveness-a-44-country-study-separates-holding', '2026-12-14-tired-spending-more-time-than-usual-with-people-youre-close') and merged_into is not null;

-- Verification, to run in the same sitting:
--   select count(*) from public.news_stories
--     where story_date in ('2026-12-14', '2026-12-15');  -- expect 2
--   select count(*) from public.news_stories where pinned;           -- expect at most 1
--   select title from public.news_stories where title ~ '[^[:ascii:]]' limit 5;
--     -- eyeball these: accented text must read correctly, not as mojibake
