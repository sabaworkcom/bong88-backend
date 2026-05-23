--1. Update events on SVRPROD:

IF @@SERVERNAME<> 'DBCLS1\SDBPROD'
begin 
	print 'wrong server'
	return;
end

--Update events - DB02.bodb02:
--ENGLISH PREMIER LEAGUE - Stoke City -vs- Chelsea - First Goal Method
select * from outright with (nolock) where leagueid = 33674
 
SELECT * 
FROM outright WITH (nolock)
WHERE orid IN (3068588,
3068606,
3068607,
3068608,
3068609)

SELECT * 
FROM outright_ex WITH (nolock)
WHERE orid_ex IN (3068588,
3068606,
3068607,
3068608,
3068609)

UPDATE outright_ex with (updlock,rowlock) 
SET oddsstatus_ex = 'running', 
	status_ex = NULL  , 
	changetime_ex = getdate(),
	IsDeadheat_ex = NULL
WHERE orid_ex IN(3068588,
3068606,
3068607,
3068608,
3068609)

GO

--2. Update tickets on SDBTRANS1:

IF @@SERVERNAME<> 'SDBTRANS1'
begin 
	print 'wrong server'
	return;
end

--------------------******************-----------------------
----update tickets - SDBTRANS1.TransDB
--------------------******************-----------------------
 
DECLARE @matchid INT
/*Get outrights need to be unsettled
3068588,
3068606,
3068607,
3068608,
3068609
*/
select @matchid = 3068588 --do for ONE BY ONE outright
 
-------------------------------------------------------------
---        CAPTURE value BALANCE before settlement        ---
---------------------------VVVV------------------------------
 
CREATE TABLE #BalanceBefore (custid int PRIMARY KEY, balance money)
 
INSERT INTO #BalanceBefore
SELECT custid, sum(winlost-actual_stake+playercomm)
FROM dbo.bettrans with (rowlock)
WHERE matchid = @matchid
    and bettype = 10
	and statusID NOT IN (101, 102)
Group by custid
 
 
--Unsettle tickets
 
SELECT winlostdate,* FROM bettrans WITH (nolock) WHERE matchid = @matchid
 
UPDATE bettrans WITH (ROWLOCK, UPDLOCK)
SET
    ruben = 0, status = 'running', statusID = 0,
	statuswinlost = NULL,
    winlost = 0, TWinLost=0,
	playercomm = 0, TComm=0
WHERE matchid = @matchid AND 
	bettype=10 AND		
	    --status NOT IN ('running','waiting','void','reject')
	    statusID NOT IN (0,1,102,101)

UPDATE dbo.BetTrans_Agent with (ROWLOCK, UPDLOCK)
SET
	status = 'running', statusID = 0,
	awinlost = 0, acomm = 0
WHERE
	 matchid = @matchid AND 
	 bettype=10 AND		
	--status NOT IN ('running','waiting','void','reject')
	statusID NOT IN (0,1,102,101)
	    
 
-------------------------------------------------------------
---         CAPTURE value BALANCE after unsettlement        ---
---------------------------VVVV------------------------------
CREATE TABLE #BalanceAfter (custid int PRIMARY KEY , balance money)
 
INSERT INTO #BalanceAfter
SELECT custid,sum( winlost-actual_stake+playercomm)
FROM dbo.bettrans with (rowlock)
WHERE matchid = @matchid and bettype = 10
Group by custid
         
-------------------------------------------------------------
---                   compare BALANCE                     ---
---------------------------VVVV------------------------------
CREATE TABLE #Balance (custid int not null , balance money, Increased bit not null , PRIMARY KEY CLUSTERED(custid, Increased))
 
INSERT INTO #Balance
SELECT b.custid, a.balance - b.balance, CASE WHEN a.balance > b.balance THEN 1 ELSE 0 END
FROM #BalanceBefore b
        INNER JOIN #BalanceAfter a ON b.custid = a.custid
WHERE b.balance <> a.balance
 
CREATE INDEX IX_Balance_Increased ON #Balance (Increased)
 
INSERT INTO dbo.BalancePendingDebit (custid, balance)
SELECT custid, ABS(balance)
FROM #Balance
WHERE Increased = 0
 
INSERT INTO dbo.BalancePendingCredit (custid, balance)
SELECT custid, balance
FROM #Balance
WHERE Increased = 1
                  
---------------------------------------------------
DROP TABLE #Balance
DROP TABLE #BalanceBefore
DROP TABLE #BalanceAfter   