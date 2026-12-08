DROP TABLE IF EXISTS dbo.t_simpsons_spend_per_member;
GO

CREATE TABLE dbo.t_simpsons_spend_per_member
(card_member   VARCHAR(100) NOT NULL,
 total_spent   DECIMAL(18,2) NOT NULL
               DEFAULT 0,
 CONSTRAINT PK_t_simpsons_spend_per_member PRIMARY KEY CLUSTERED(card_member ASC)
);
GO
