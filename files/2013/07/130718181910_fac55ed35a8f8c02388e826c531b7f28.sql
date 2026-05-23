

use bodb02
go
/*
Created:20130708@Jim
Task : DBA-Remove "Suspended" status
DB: DBTRANS.bodb02
Original 
Revisions:    

*/

DECLARE @LicenseeID INT 
DECLARE @LicenseeName VARCHAR(50)
DECLARE @i INT, @j INT ,@max INT 
CREATE TABLE #tmpAgent (CustID INT)
CREATE TABLE #tmpSuspended  (ID INT IDENTITY(1,1) , CustID INT )
SELECT @LicenseeName='12Bet' --- run step by step per one licensee


SELECT @LicenseeID=LicenseeID 
FROM DBLIC.bodb_licensee.dbo.licensees WITH (NOLOCK)
WHERE licenseename=ltrim(rtrim(@LicenseeName))

INSERT INTO #tmpAgent (CustID)
SELECT CustID 
FROM DBLIC.bodb_Licensee.dbo.LicenseeCust WITH(NOLOCK)
WHERE licenseeID=@LicenseeID

INSERT INTO #tmpSuspended
SELECT 
		c.CustID 
FROM dbo.CustInfo c WITH (NOLOCK)
	INNER JOIN #tmpAgent a ON a.CustID=c.recommend
WHERE c.RoleID=1
		--- Suspended ---	
		AND ISNULL(c.reject,0)=1
		AND ISNULL(c.closed,0)= 0
 
SELECT @i=10
		,@j=1
		,@max=(max(ID)/@i+1)
FROM  #tmpSuspended


---- Update status
WHILE (@j<=@max)
BEGIN 
	UPDATE dbo.CustInfo WITH (ROWLOCK,UPDLOCK)	
	SET Closed=1,--- Closed 
		reject=0	
	FROM dbo.CustInfo ci
		INNER JOIN #tmpSuspended t ON ci.CustID=t.CustID
	WHERE ci.RoleID=1
		AND t.ID BETWEEN @i*(@j-1)+1 AND @i*@j
	SET @j=@j+1
END 	
DROP TABLE 	#tmpAgent
DROP TABLE  #tmpSuspended 


/*
---  scrip to  revert data if got any problem 
UPDATE dbo.CustInfo WITH (ROWLOCK,UPDLOCK)	
	SET Closed=0  
	FROM dbo.CustInfo ci
WHERE ci.closed=1 AND ci.reject=1
*/
