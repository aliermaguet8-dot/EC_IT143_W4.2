-- Q: How much has each card member spent in total?

-- A: Let's group the card transactions by member and add up the amounts...


-- 1) Reload data

TRUNCATE TABLE dbo.t_simpsons_spend_per_member;

INSERT INTO dbo.t_simpsons_spend_per_member
SELECT v.card_member
      ,v.total_spent
  FROM dbo.v_simpsons_spend_per_member_load AS v;

-- 2) Review results

SELECT t.*
  FROM dbo.t_simpsons_spend_per_member AS t;
