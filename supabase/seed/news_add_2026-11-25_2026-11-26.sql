-- PARTIAL load for public.news_stories, GENERATED from content/news.json.
--
--   npm run build:news-seed -- --only 2026-11-25 --only 2026-11-26 --write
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
-- Generated from 3 stories for 2026-11-25, 2026-11-26, out of 141 in the file.
--
-- ⚠️ PARTIAL. This touches ONLY the rows listed below. It is not a
-- replacement for supabase/seed/news_seed.sql and does not reconcile
-- anything it omits.

insert into public.news_stories
  (slug, legacy_id, story_date, sort_order, title, source, url, summary, implications, tags, pinned, status)
values
  ('2026-11-26-learning-out-of-interest-takes-less-mental-effort-than', '2026-11-26-0', '2026-11-26'::date, 0, 'Learning out of interest takes less mental effort than learning for money, a Sorbonne study finds', 'Communications Psychology (Sorbonne University)', 'https://www.nature.com/articles/s44271-026-00550-4', 'Sorbonne University researchers Jade Seguin and Mathias Pessiglione had 147 volunteers memorise general-knowledge facts that varied in how interesting they were and in how much money correct recall paid. Interest and money both improved memory, but pupil measurements showed that, for the same gain in performance, interest required less effort than reward. The authors, publishing in Communications Psychology (31 October), argue that working from intrinsic motivation may ease the load on cognitive effort and help prevent fatigue and burnout.', 'When you have to learn something hard, look for the angle that genuinely interests you (a question you want answered, a problem you care about) rather than relying only on the deadline or the promotion to push you through. Notice which parts of your job drain you despite the rewards: that is useful evidence when you are choosing projects or a next role.', ARRAY['leadership and culture', 'skills development', 'research and insights']::text[], false, 'published'),
  ('2026-11-25-disliking-ai-doesnt-protect-you-from-its-influence-people', '2026-11-25-0', '2026-11-25'::date, 0, 'Disliking AI doesn’t protect you from its influence: people who prefer human advisers still follow AI advice just as much', 'Personality and Social Psychology Bulletin (City St George’s, University of London)', 'https://doi.org/10.1177/01461672261506408', 'In three incentivised investment experiments with more than 1,250 participants, published in Personality and Social Psychology Bulletin, most people said they preferred a human adviser over an AI. Yet when given advice, they adjusted their decisions by about the same amount whether it came from AI or a human. Preferring a human had little or no link to how much AI advice swayed people; how trustworthy and competent the adviser was did predict it (Study 3).', 'Don’t treat your scepticism about AI as a safeguard: before reading an AI’s suggestion on a judgement call, write down your own answer and reasoning, then compare the two deliberately. This habit keeps your judgement in charge whatever your feelings about the tool.', ARRAY['skills development', 'research and insights']::text[], false, 'published'),
  ('2026-11-25-the-quitting-paradox-too-few-or-too-many-workplace', '2026-11-25-1', '2026-11-25'::date, 1, 'The quitting paradox: too few or too many workplace connections may both raise the risk of leaving', 'Bocconi University', 'https://phys.org/news/2026-11-workplace-reveal-paradox.html', 'Across two experiments (115 students and 850 US participants), five years of data on 298 professionals and records on about 500,000 US federal employees, Alessandro Iorio and Shad Morris find a U-shaped link between work contacts and quitting. Too few ties limit access to information, too many bring overload, and the risk is lowest in between. The field data support the pattern but do not by themselves establish causality.', 'Look at your own network before assuming that more networking is better. If you lack information, build a few ties that supply it; if everyone comes to you, treat slow replies, lapses in concentration and mistakes as overload signals, and redirect some requests or write answers down once in a shared place.', ARRAY['leadership and culture', 'research and insights']::text[], false, 'published')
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
 where slug in ('2026-11-26-learning-out-of-interest-takes-less-mental-effort-than', '2026-11-25-disliking-ai-doesnt-protect-you-from-its-influence-people', '2026-11-25-the-quitting-paradox-too-few-or-too-many-workplace') and merged_into is not null;

-- Verification, to run in the same sitting:
--   select count(*) from public.news_stories
--     where story_date in ('2026-11-25', '2026-11-26');  -- expect 3
--   select count(*) from public.news_stories where pinned;           -- expect at most 1
--   select title from public.news_stories where title ~ '[^[:ascii:]]' limit 5;
--     -- eyeball these: accented text must read correctly, not as mojibake
