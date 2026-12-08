DROP PROCEDURE IF EXISTS dbo.usp_simpsons_spend_per_member_load;
GO

CREATE PROCEDURE dbo.usp_simpsons_spend_per_member_load
AS

/*************************************************************************************************************
NAME:    dbo.usp_simpsons_spend_per_member_load
PURPOSE: Simpsons spend per member - Load user stored procedure

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   --------------------------------------------------------------------------------
1.0     12/07/2026   DAM           1. Built this script for EC IT143


RUNTIME:
1s

NOTES:
This script exists to help me learn step 7 of 8 in the Answer Focused Approach for T-SQL Data Manipulation

*************************************************************************************************************/

BEGIN

    -- 1) Reload data

    TRUNCATE TABLE dbo.t_simpsons_spend_per_member;

    INSERT INTO dbo.t_simpsons_spend_per_member
    SELECT v.card_member
          ,v.total_spent
      FROM dbo.v_simpsons_spend_per_member_load AS v;

    -- 2) Review results

    SELECT t.*
      FROM dbo.t_simpsons_spend_per_member AS t;

END;
GO
