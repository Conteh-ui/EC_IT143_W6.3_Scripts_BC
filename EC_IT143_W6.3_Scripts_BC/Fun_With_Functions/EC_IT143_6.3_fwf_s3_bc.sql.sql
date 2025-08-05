/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwf_s3_bc.sql
PURPOSE: Research and test a solution using the function

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Created initial test query.

RUNTIME: 
Xm Xs

NOTES: 
This script tests the function with sample data.

******************************************************************************************************************/

SELECT 
    ContactName,
    dbo.udf_GetFirstName(ContactName) AS FirstName
FROM 
    Customers;-