-- PARTIAL load for public.news_stories, GENERATED from content/news.json.
--
--   npm run build:news-seed -- --only 2026-11-23 --only 2026-12-07 --only 2026-12-08 --write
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
-- Generated from 6 stories for 2026-11-23, 2026-12-07, 2026-12-08, out of 159 in the file.
--
-- ⚠️ PARTIAL. This touches ONLY the rows listed below. It is not a
-- replacement for supabase/seed/news_seed.sql and does not reconcile
-- anything it omits.

insert into public.news_stories
  (slug, legacy_id, story_date, sort_order, title, source, url, summary, implications, tags, pinned, status)
values
  ('2026-12-08-managers-give-women-less-credit-for-empathy-when-rating', '2026-12-08-0', '2026-12-08'::date, 0, 'Managers give women less credit for empathy when rating performance', 'Journal of Organizational Behavior', 'https://doi.org/10.1002/job.70116', 'Across two video-vignette experiments and a field study in which MBA students were rated by their real supervisors, emotional understanding predicted performance ratings much less strongly for women than for men. Supervisors who most believed women are ‘naturally’ empathetic were both less likely to notice a woman’s emotional understanding and less likely to count it as performance; the same stereotype did not affect how they rated men. The paper, by Shim, Seo and colleagues, appears in the Journal of Organizational Behavior.', 'If your contribution includes reading people, defusing conflict or understanding what your team needs, don’t assume your manager sees it as skill: describe it in terms of the decisions and results it produced, and put it in your self-review. If you rate others, ask yourself whether you are counting someone’s empathy as their work or as their personality.', ARRAY['leadership and culture', 'research and insights']::text[], false, 'published'),
  ('2026-12-08-when-teachers-leaned-on-ai-to-prepare-lessons-students-lost', '2026-12-08-1', '2026-12-08'::date, 1, 'When teachers leaned on AI to prepare lessons, students lost motivation, and weaker teachers lost the most', 'SSRN (Wharton)', 'https://ssrn.com/abstract=7007339', 'A year-long field experiment across 14 Turkish middle and high schools (193 teachers, 2,816 students) by Alp Sungu, Angela Duckworth and Benjamin Lira gave half the teachers a GPT-based lesson-prep assistant. Students of AI-assisted teachers found classes less interesting, less enjoyable and less important, and their motivation fell, most of all where teachers used it heavily. Average test scores did not drop, but scores and confidence fell sharply for students of low-performing teachers, while high-performing teachers saw no harm; the authors attribute this to generic AI output replacing the teacher’s own voice.', 'If your work depends on people trusting and engaging with you (presenting, mentoring, writing for a team), notice where AI drafts are flattening your own voice, and keep the framing, examples and judgment visibly yours. The study suggests AI magnifies the skill you already have rather than replacing it, so keep building the underlying craft rather than treating the tool as a stand-in for it.', ARRAY['leadership and culture', 'skills development', 'research and insights']::text[], false, 'published'),
  ('2026-12-07-gratitude-reinforces-the-kind-of-envy-that-drives-self', '2026-12-07-0', '2026-12-07'::date, 0, 'Gratitude reinforces the kind of envy that drives self-improvement, while resentful envy lingers', 'European Management Journal', 'https://doi.org/10.1016/j.emj.2026.10.008', 'Researchers at Ritsumeikan University and the University of Tokyo surveyed 269 office workers in Japan who envied a coworker with a better relationship with their supervisor, twice a week apart (European Management Journal). Benign envy was linked to self-improvement, while malicious envy persisted more over the week and was linked to intentions such as withholding information or disrupting a coworker’s work. Expressing gratitude strengthened existing benign envy, but serenity did not, and the authors caution that gratitude is not a cure for every negative emotion.', 'When you feel envy of a colleague, treat it as information about what you want and ask what they do that you could learn from, which is the benign path the study links to self-improvement. Practising gratitude for what you do have can reinforce that path, but if the envy has turned resentful, look at the fairness or transparency problem behind it rather than trying to feel it away.', ARRAY['leadership and culture', 'research and insights']::text[], false, 'published'),
  ('2026-11-23-wanting-to-look-perfect-to-your-manager-can-tip-into', '2026-11-23-0', '2026-11-23'::date, 0, 'Wanting to look perfect to your manager can tip into overcommitment and workaholism, even under a supportive boss', 'Adelaide University', 'https://www.eurekalert.org/news-releases/1153139', 'Three survey studies of more than 700 service-sector employees in China and the UK found that people who strongly want to appear flawless to their manager tend to overcommit, and that overcommitment is linked to workaholism. Supportive, servant-style leadership can make this worse rather than better, because these employees respond to a good boss by hiding mistakes, concealing weaknesses and staying late to keep up the image. The authors separate this from classic perfectionism: the driver is how you want to be seen, not the standards you hold.', 'Notice whether your extra hours are aimed at the work or at your manager’s impression of you, and test it by naming one mistake or limit openly this week. Setting a boundary or saying no to a good manager is not a sign of low commitment, and treating it as one is the pattern that predicts burnout.', ARRAY['leadership and culture', 'research and insights']::text[], false, 'published'),
  ('2026-11-23-the-trouble-with-continuous-personal-growth-people-build', '2026-11-23-1', '2026-11-23'::date, 1, 'The trouble with continuous personal growth: people build skills but lack the calm and adventure to renew themselves', 'MIT Sloan Management Review (Lynda Gratton)', 'https://sloanreview.mit.edu/article/the-trouble-with-continuous-personal-growth/', 'Drawing on a self-assessment taken by more than 550 people, Lynda Gratton finds that people rate themselves strong on mastery and knowing, but that building capability is not the same as renewal. Calm, the space to pause and reflect, was the weakest of her eight ‘threads’, while 73% said adventure, meaning exposure to unfamiliar roles and experiences, needs renewing. This is a column based on self-ratings, not a controlled study.', 'Ask yourself what you are doing only because you are already good at it, then pick one small unfamiliar experience, such as a project outside your field where you are not the expert. Protect a regular slot for reflection so that the experience turns into a change in practice.', ARRAY['skills development', 'leadership and culture']::text[], false, 'published'),
  ('2026-11-23-ostracism-is-a-workplace-wide-issue-targets-blame-themselves', '2026-11-23-2', '2026-11-23'::date, 2, 'Ostracism is a workplace-wide issue: targets blame themselves, observers blame the target, and the cycle sustains itself', 'University of Eastern Finland', 'https://www.uef.fi/en/article/ostracism-is-a-workplace-wide-issue', 'A University of Eastern Finland study of 267 health care workers at two Finnish university hospitals, published in the Scandinavian Journal of Work and Organizational Psychology, compared how targets, observers and perpetrators explain workplace ostracism. Targets often blamed themselves, observers blamed the target for being different or not fitting in, and perpetrators justified the exclusion as self-defence or as normal; together these interpretations kept the exclusion going. The reasons given were often contradictory (talking too much or too little), pointing to unwritten norms, favouritism and cliques rather than anything the excluded person did.', 'If you are being left out, check before blaming yourself: contradictory ‘reasons’ are a sign you are running into a group norm, not a personal failing, and naming that can help you choose whether to act on it or move. If you are watching it happen, notice that your quiet explanation of why someone ‘doesn’t fit’ is part of what keeps it going, and a small act of inclusion breaks the loop.', ARRAY['leadership and culture', 'research and insights']::text[], false, 'published')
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
 where slug in ('2026-12-08-managers-give-women-less-credit-for-empathy-when-rating', '2026-12-08-when-teachers-leaned-on-ai-to-prepare-lessons-students-lost', '2026-12-07-gratitude-reinforces-the-kind-of-envy-that-drives-self', '2026-11-23-wanting-to-look-perfect-to-your-manager-can-tip-into', '2026-11-23-the-trouble-with-continuous-personal-growth-people-build', '2026-11-23-ostracism-is-a-workplace-wide-issue-targets-blame-themselves') and merged_into is not null;

-- Verification, to run in the same sitting:
--   select count(*) from public.news_stories
--     where story_date in ('2026-11-23', '2026-12-07', '2026-12-08');  -- expect 6
--   select count(*) from public.news_stories where pinned;           -- expect at most 1
--   select title from public.news_stories where title ~ '[^[:ascii:]]' limit 5;
--     -- eyeball these: accented text must read correctly, not as mojibake
