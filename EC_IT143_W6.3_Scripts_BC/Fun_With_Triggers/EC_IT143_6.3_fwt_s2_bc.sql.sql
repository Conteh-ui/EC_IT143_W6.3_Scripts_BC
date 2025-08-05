/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwt_s2_bc.sql
PURPOSE: Begin creating an answer by adding columns

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Added last_modified_date column.

RUNTIME: 
Xm Xs

NOTES: 
This script adds necessary columns for tracking modifications.

******************************************************************************************************************/

ALTER TABLE dbo.t_hello_world
ADD last_modified_date DATETIME DEFAULT GETDATE(),
    last_modified_by VARCHAR(50);