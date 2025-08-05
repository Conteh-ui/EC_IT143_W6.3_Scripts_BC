/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwt_s3_bc.sql
PURPOSE: Research and test a solution using triggers

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Created initial trigger structure.

RUNTIME: 
Xm Xs

NOTES: 
This script starts building the AFTER UPDATE trigger.

******************************************************************************************************************/

CREATE TRIGGER trg_hello_world_last_mod ON dbo.t_hello_world
AFTER UPDATE
AS
BEGIN
    UPDATE t_hello_world
    SET last_modified_date = GETDATE(),
        last_modified_by = SUSER_SNAME()
    WHERE CustomerID IN (SELECT CustomerID FROM inserted);
END;
GO