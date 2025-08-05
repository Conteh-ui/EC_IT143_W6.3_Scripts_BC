/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwt_s4_bc.sql
PURPOSE: Create an AFTER UPDATE trigger

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Created final trigger.

RUNTIME: 
Xm Xs

NOTES: 
This script completes the AFTER UPDATE trigger.

******************************************************************************************************************/

IF OBJECT_ID('trg_hello_world_last_mod', 'TR') IS NOT NULL
    DROP TRIGGER trg_hello_world_last_mod;
GO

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