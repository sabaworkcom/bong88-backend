use bodb02
go
/*
Created:20130708@Jim
Task : DBA-Remove "Suspended" status
DB: DBTRANS.bodb02
Original 
Revisions:    

*/

SELECT lc.CustID,lc.LicenseeID,l.LicenseeName 
		INTO #Agent 
FROM DBLIC.bodb_Licensee.dbo.LicenseeCust lc WITH (NOLOCK)
	INNER JOIN DBLIC.bodb_licensee.dbo.Licensees l WITH (NOLOCK) ON lc.LicenseeID=l.LicenseeID

SELECT 
	a.LicenseeID,
	a.LicenseeName,
	ISNULL(SUM(CASE WHEN Closed = 0 AND ISNULL(reject,0) = 0 THEN 1 ELSE 0 END), 0) as TotalMemberActive,
	ISNULL(SUM(CASE WHEN Closed = 1 THEN 1 ELSE 0 END), 0) as TotalMemberClosed,
	ISNULL(SUM(CASE WHEN ISNULL(reject,0) = 1 AND closed = 0 THEN 1 ELSE 0 END), 0) TotalMemberSuspended 
FROM dbo.CustInfo c WITH (NOLOCK)
	INNER JOIN #Agent a ON c.Recommend=a.CustID
WHERE c.RoleID=1
GROUP BY 
	a.LicenseeID,
	a.LicenseeName
ORDER BY A.licenseeID

DROP TABLE #Agent 
