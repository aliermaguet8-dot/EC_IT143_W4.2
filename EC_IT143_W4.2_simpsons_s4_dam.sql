DROP VIEW IF EXISTS dbo.v_simpsons_spend_per_member_load;
GO

CREATE VIEW dbo.v_simpsons_spend_per_member_load
AS

/*************************************************************************************************************
NAME:    dbo.v_simpsons_spend_per_member_load
PURPOSE: Create the Simpsons spend per member - Load view

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   --------------------------------------------------------------------------------
1.0     12/07/2026   DAM           1. Built this script for EC IT143


RUNTIME:
1s

NOTES:
This script exists to help me learn step 4 of 8 in the Answer Focused Approach for T-SQL Data Manipulation

*************************************************************************************************************/

    SELECT Card_Member AS card_member
          ,SUM(Amount) AS total_spent
      FROM Simpsons.dbo.Planet_Express
     WHERE Card_Member IS NOT NULL
     GROUP BY Card_Member;

GO
