/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwf_s5_bc.sql
PURPOSE: Test results to see if they are as expected

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Created test queries.

RUNTIME: 
Xm Xs

NOTES: 
This script verifies the function works correctly.

******************************************************************************************************************/

SELECT 
    ContactName,
    dbo.udf_GetFirstName(ContactName) AS FirstName
FROM 
    Customers;