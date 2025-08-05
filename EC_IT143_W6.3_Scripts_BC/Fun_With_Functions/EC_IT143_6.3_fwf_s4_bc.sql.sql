/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwf_s4_bc.sql
PURPOSE: Create the scalar function to extract first names

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Created final function.

RUNTIME: 
Xm Xs

NOTES: 
This script completes the scalar function.

******************************************************************************************************************/

IF OBJECT_ID('dbo.udf_GetFirstName', 'FN') IS NOT NULL
    DROP FUNCTION dbo.udf_GetFirstName;
GO

CREATE FUNCTION dbo.udf_GetFirstName (@FullName NVARCHAR(100))
RETURNS NVARCHAR(50)
AS
BEGIN
    DECLARE @FirstName NVARCHAR(50);
    SET @FirstName = LEFT(@FullName, CHARINDEX(' ', @FullName + ' ') - 1);
    RETURN @FirstName;
END;
GO