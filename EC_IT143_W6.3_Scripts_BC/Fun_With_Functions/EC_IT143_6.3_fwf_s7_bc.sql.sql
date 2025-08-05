/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwf_s7_bc.sql
PURPOSE: Perform a “0 results expected” test

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Created 0-results test.

RUNTIME: 
Xm Xs

NOTES: 
This script ensures the function handles edge cases.

******************************************************************************************************************/

SELECT 
    ContactName,
    dbo.udf_GetFirstName(ContactName) AS FirstName
FROM 
    Customers
WHERE 
    ContactName IS NULL OR ContactName = '';