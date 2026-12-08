-- Q: How much has each card member spent in total?

-- A: Let's group the card transactions by member and add up the amounts...

SELECT v.card_member
      ,v.total_spent
      INTO dbo.t_simpsons_spend_per_member
  FROM dbo.v_simpsons_spend_per_member_load AS v;
