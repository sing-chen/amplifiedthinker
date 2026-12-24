-- PARTIAL load for public.news_stories, GENERATED from content/news.json.
--
--   npm run build:news-seed -- --only 2026-12-16 --only 2026-12-18 --only 2026-12-21 --only 2026-12-22 --write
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
-- Generated from 6 stories for 2026-12-16, 2026-12-18, 2026-12-21, 2026-12-22, out of 178 in the file.
--
-- ⚠️ PARTIAL. This touches ONLY the rows listed below. It is not a
-- replacement for supabase/seed/news_seed.sql and does not reconcile
-- anything it omits.

insert into public.news_stories
  (slug, legacy_id, story_date, sort_order, title, source, url, summary, implications, tags, pinned, status)
values
  ('2026-12-22-uk-state-of-sales-2026-teams-whose-managers-coach-regularly', '2026-12-22-0', '2026-12-22'::date, 0, 'UK State of Sales 2026: teams whose managers coach regularly hit target far more often, while AI agents made no difference', 'Warwick Business School (Sales Excellence Hub)', 'https://www.wbs.ac.uk/news/why-coaching-not-ai-could-be-the-key-to-hitting-sales-targets/', 'The 2026 UK State of Sales report from Warwick Business School’s Sales Excellence Hub looked for the first time at what separates teams that hit target from those that miss. Where managers coach regularly, 67% of respondents say their organisation hits target, against 38% where they do not. Staff who feel supported with stress and workload are 1.8 times more likely to be on a target-hitting team. AI agents made no difference to results, but people who rated their AI tools as well integrated were 1.6 times more likely to hit target.', 'If you are not getting regular coaching, ask for it explicitly, or find a peer or mentor who will review your work with you each month. It is one of the clearest differences between teams that perform and teams that don’t. Judge a new AI tool by whether it fits your actual workflow, not by how advanced it is.', ARRAY['leadership and culture', 'skills development', 'research and insights']::text[], false, 'published'),
  ('2026-12-21-uneven-wellbeing-between-colleagues-not-just-low-average', '2026-12-21-0', '2026-12-21'::date, 0, 'Uneven wellbeing between colleagues, not just low average wellbeing, predicts weaker commitment, more conflict and lower performance', 'The International Journal of Human Resource Management (University of East Anglia and University of Kassel)', 'https://www.tandfonline.com/doi/full/10.1080/09585192.2026.2777699', 'Kevin Daniels and Sandra Ohly analysed survey data from 763 UK workplaces and more than 12,300 employees and managers. Workplaces where wellbeing was spread unevenly among staff had lower productivity and financial performance, weaker commitment, and more grievances and disciplinary cases, whatever the average level of wellbeing. Lower commitment explained much of the link, and the authors suggest employees watch how the least well-off colleagues are treated as a sign of whether the employer cares.', 'When you judge whether a team or employer is a good place to grow, look past how you are doing and notice how the most stretched or least supported colleagues are treated. A wide gap is an early sign that commitment and cooperation will erode around you, and backing struggling peers also protects your own environment.', ARRAY['leadership and culture', 'research and insights']::text[], false, 'published'),
  ('2026-12-18-too-much-passion-on-your-most-fired-up-days-you-over-invest', '2026-12-18-0', '2026-12-18'::date, 0, 'Too much passion? On your most fired-up days, you over-invest in the tasks you love and neglect the ones that matter most', 'Organization Science (INFORMS)', 'https://pubsonline.informs.org/doi/10.1287/orsc.2024.19447', 'Researchers from Harvard Business School, Penn State and Beijing Jiaotong University tracked 792 nurses over 7,810 workdays, with supervisor-rated performance, and ran two pre-registered experiments. On days when passion ran especially high, people fixated on the tasks they cared about most and kept investing in them after other duties had become more important, which lowered that day’s performance. Generally passionate workers still performed better overall, but they paid a steeper price on their peak-passion days, so the returns to passion diminish at the top.', 'On the days you feel most energised by a piece of work, pause to check your whole task list against what is actually most important today, not just what you most enjoy. Treat passion as fuel to direct, not a compass to follow.', ARRAY['leadership and culture', 'research and insights']::text[], false, 'published'),
  ('2026-12-18-ilo-places-where-employers-want-analytical-writing-and', '2026-12-18-1', '2026-12-18'::date, 1, 'ILO: places where employers want analytical, writing and project-management skills gain the most jobs from new technology, while places that ask mainly for AI and machine-learning skills do not', 'International Labour Organization', 'https://www.ilo.org/resource/news/tech-skills-alone-are-not-enough-job-growth-ilo-finds', 'ILO Working Paper 186 covers 1,015 subnational areas in 69 countries. Where employers more often asked for cognitive skills (analytical reasoning, problem solving), digital literacy, writing, finance and project management, exposure to 40 emerging digital technologies brought larger employment gains. Where they mainly sought advanced technical skills such as machine learning and AI, the gains were weaker or inconsistent. The ILO concludes that no single skill set guarantees adaptation, and that specific skills matter beyond formal education.', 'If your development plan is mostly about learning the newest technical tool, balance it with the skills this study found protect jobs: structuring a problem, writing clearly and running a project end to end. Look at your last few months of learning and ask which of these it actually built.', ARRAY['skills development', 'research and insights']::text[], false, 'published'),
  ('2026-12-16-oecd-short-flexible-employer-funded-training-in-leadership', '2026-12-16-0', '2026-12-16'::date, 0, 'OECD: short, flexible, employer-funded training in leadership, teamwork and project management carries the largest wage premiums', 'OECD', 'https://www.oecd.org/en/publications/returns-to-skills-and-training_e3adbf54-en.html', 'Using the 2022–23 Survey of Adult Skills across 31 countries, the OECD finds that literacy, numeracy and problem-solving skills remain strong predictors of employment and wages, and that skills pay across a wider range of jobs than years of education do. Among adult learning, non-formal training is linked to the largest wage premiums, especially training in teamwork, leadership and project management; online, short and recurring formats did as well as longer traditional programmes. Employer-funded training during working hours was associated with stronger outcomes, while certification added little value. The findings are correlational.', 'When you choose your next course, favour short, practical training in leading, collaborating and running projects, and ask your employer to fund it and fit it into work time, rather than chasing a certificate for its own sake. Keep your core reasoning skills sharp, because they pay across almost every kind of job.', ARRAY['skills development', 'research and insights']::text[], false, 'published'),
  ('2026-12-16-microsofts-new-future-of-work-report-2026-ai-can-quietly', '2026-12-16-1', '2026-12-16'::date, 1, 'Microsoft’s New Future of Work Report 2026: AI can quietly erode the skills it helps you perform, unless you use it in ways that keep you thinking', 'Microsoft (New Future of Work Report 2026)', 'https://microsoft.github.io/nfw-reader/reports/2026/', 'Microsoft’s annual synthesis of research on AI and work looks at individuals, teams, organizations and society. On skills, the evidence is mixed. Junior patent lawyers did better work with AI but showed no average gain once the tool was removed, and developers who learned a new library with AI scored 4.15 points lower on a 27-point mastery quiz. But workers whose AI tool made them clarify goals and break down tasks wrote better, kept the advantage after the prompts were removed, and remembered more of their work three days later. One study in the report also finds a substantial decrease in junior hiring for technical roles after firms adopted an AI coding assistant.', 'When you use AI to learn something new, make it work you: state your goal, break the task down yourself, and check the assumptions in its plan before you accept it. Doing it for you is faster today, but it costs you the judgment you will need when the tool is wrong or unavailable.', ARRAY['skills development', 'research and insights']::text[], false, 'published')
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
 where slug in ('2026-12-22-uk-state-of-sales-2026-teams-whose-managers-coach-regularly', '2026-12-21-uneven-wellbeing-between-colleagues-not-just-low-average', '2026-12-18-too-much-passion-on-your-most-fired-up-days-you-over-invest', '2026-12-18-ilo-places-where-employers-want-analytical-writing-and', '2026-12-16-oecd-short-flexible-employer-funded-training-in-leadership', '2026-12-16-microsofts-new-future-of-work-report-2026-ai-can-quietly') and merged_into is not null;

-- Verification, to run in the same sitting:
--   select count(*) from public.news_stories
--     where story_date in ('2026-12-16', '2026-12-18', '2026-12-21', '2026-12-22');  -- expect 6
--   select count(*) from public.news_stories where pinned;           -- expect at most 1
--   select title from public.news_stories where title ~ '[^[:ascii:]]' limit 5;
--     -- eyeball these: accented text must read correctly, not as mojibake
