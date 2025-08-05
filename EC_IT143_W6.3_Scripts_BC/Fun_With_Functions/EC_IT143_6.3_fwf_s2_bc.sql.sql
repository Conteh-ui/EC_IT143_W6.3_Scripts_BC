/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwf_s2_bc.sql
PURPOSE: Begin creating an answer by defining the function structure

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Created initial function structure.

RUNTIME: 
Xm Xs

NOTES: 
This script starts building the scalar function.

******************************************************************************************************************/

CREATE FUNCTION dbo.udf_GetFirstName (@FullName NVARCHAR(100))
RETURNS NVARCHAR(50)
AS
BEGIN
    DECLARE @FirstName NVARCHAR(50);
    SET @FirstName = LEFT(@FullName, CHARINDEX(' ', @FullName + ' ') - 1);
    RETURN @FirstName;
END;
GO