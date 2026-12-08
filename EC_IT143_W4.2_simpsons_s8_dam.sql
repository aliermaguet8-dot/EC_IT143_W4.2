-- Q: How much has each card member spent in total?

-- A: Let's group the card transactions by member and add up the amounts...

EXEC dbo.usp_simpsons_spend_per_member_load;
