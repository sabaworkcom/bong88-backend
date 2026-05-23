-- Racing
USE [bodb_licensee]
GO

--#### DECLARE VARIABLE
DECLARE @LicenseeName varchar(50), @productName varchar(50) 
DECLARE @LicenseeID int, @productID int

--#### SET VALUES 
SELECT @LicenseeName='W88',@productName='Racing'

---### CAN THAN CUI LUA :)
---### LAY FUNCTIONID LIEN QUAN DEN RACING
---### SELECT * FROM FUNCTIONS WHERE UPPER(name) like '%RACING%'
---### 
SELECT functionid  
INTO #tmp_Funtions
FROM FUNCTIONS WHERE name LIKE '%racing%'


SELECT @LicenseeID=l.LicenseeID
FROM Licensees l WITH (NOLOCK)
WHERE licenseename = @LicenseeName

SELECT @productID = productid
FROM product3rd WITH (NOLOCK)
WHERE productName=@productName


--### LICENSEEPRODUCT3RD
IF NOT EXISTS(SELECT 1 FROM LicenseeProduct3rd WHERE ProductID=@productID AND LicenseeID=@LicenseeID)
BEGIN
	INSERT INTO LicenseeProduct3rd (LicenseeID,ProductID,Comm,Winloss)
	SELECT @LicenseeID AS LicenseeID,@productID AS ProductID,1 AS Comm, 0 AS Winloss
END
  

--### LICENSEEFUNCTIONS
DELETE FROM LicenseeFunctions WITH (ROWLOCK,UPDLOCK) 
WHERE LicenseeID = @LicenseeID AND FunctionId IN (SELECT functionid FROM #tmp_Funtions)

INSERT INTO LicenseeFunctions (licenseeID,FunctionId) 
SELECT @LicenseeID,functionid FROM #tmp_Funtions

	
--### LICENSEEUSERFUNCTIONS
DELETE FROM LicenseeUserFunctions WITH (ROWLOCK,UPDLOCK)
WHERE LicenseeId = @LicenseeID AND FunctionId IN (SELECT functionid FROM #tmp_Funtions)
	
INSERT INTO LicenseeUserFunctions(UserId,FunctionId,LicenseeId)
SELECT UserId, b.functionid, @LicenseeID
FROM LicenseeUserFunctions a WITH (NOLOCK), #tmp_Funtions b
WHERE LicenseeId  = @LicenseeID AND a.FunctionId = 1 --total bets

--####
DROP TABLE #tmp_Funtions