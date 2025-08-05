/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwf_s6_bc.sql
PURPOSE: Compare UDF results to ad hoc query results

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Created comparison queries.

RUNTIME: 
Xm Xs

NOTES: 
This script compares UDF results with manual queries.

******************************************************************************************************************/

-- UDF Results
SELECT 
    ContactName,
    dbo.udf_GetFirstName(ContactName) AS FirstName
FROM 
    Customers;

-- Ad Hoc Query Results
SELECT 
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS FirstName
FROM 
    Customers;