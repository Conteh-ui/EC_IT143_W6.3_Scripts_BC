/*****************************************************************************************************************
NAME:    EC_IT143_6.3_fwt_s5_bc.sql
PURPOSE: Test results to see if they are as expected

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/05/2025   Baimba Conteh  Created test queries.

RUNTIME: 
Xm Xs

NOTES: 
This script verifies the trigger works correctly.

******************************************************************************************************************/

UPDATE t_hello_world
SET my_message = 'Hello World Updated'
WHERE my_message = 'Hello World';

SELECT * FROM t_hello_world;