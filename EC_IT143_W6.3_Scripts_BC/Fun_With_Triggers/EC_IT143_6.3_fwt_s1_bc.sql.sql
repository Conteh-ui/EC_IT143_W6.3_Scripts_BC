/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwt_s1_bc.sql
PURPOSE: Start with a question about tracking record modifications

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Created initial script to start with a question.

RUNTIME: 
Xm Xs

NOTES: 
This script defines the problem statement for tracking modifications.

******************************************************************************************************************/

-- Q1: How can we keep track of when a record was last modified?
-- A1: This works for the initial INSERT...
ALTER TABLE dbo.t_hello_world
ADD last_modified_date DATETIME DEFAULT GETDATE();