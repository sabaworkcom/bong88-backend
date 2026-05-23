--------------------------------------------------------------------------------------------------
/*
Created:20130725@Jim
Task : HotFix - LRF - DataWarehouse is inserted for new licensees
DB: DB052.bodb_licensee
Original 
Revisions:    

*/
USE bodb_licensee
GO
-- revoke permission on DW function for all licensee (exclude mansion88)
--* Licensee Function
DELETE FROM LicenseeFunctions
WHERE LicenseeId<>3 ---mansion88
	AND FunctionId in (5,44,45)
--* user function
DELETE FROM LicenseeUserFunctions
WHERE LicenseeId<>3
	AND FunctionId in (5,44,45)

----------------------------------------------------------------------------------------------------