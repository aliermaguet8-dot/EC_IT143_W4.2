-- Q: How much has each card member spent in total?

-- A: Let's group the card transactions by member and add up the amounts...

SELECT Card_Member AS card_member
      ,SUM(Amount) AS total_spent
  FROM Simpsons.dbo.Planet_Express
 WHERE Card_Member IS NOT NULL
 GROUP BY Card_Member;
