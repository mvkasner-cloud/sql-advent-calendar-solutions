-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

with ranked_scores as(
  select subject, quiz_date, score,
  first_value(score) over(partition by subject order by quiz_date) as first_score,
  last_value(score) over(partition by subject order by quiz_date ROWS BETWEEN UNBOUNDED PRECEDING and UNBOUNDED FOLLOWING) as last_score
  from daily_quiz_scores)
select distinct subject, first_score, last_score, last_score - first_score as improvement from ranked_scores
