----------------------------------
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
 
UPDATE outright 
SET oddsstatus = 'running', status = NULL  
WHERE orid IN (3068588,
3068606,
3068607,
3068608,
3068609)



---------------------------------
--------------------******************-----------------------
----update tickets - DBTRANS.bodb02
--------------------******************-----------------------
 
DECLARE @matchid INT
/*Get outrights need to be unsettled
3068588
3068606
3068607
3068608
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
Group by custid
 
 
--Unsettle tickets
 
SELECT winlostdate,* FROM bettrans WITH (nolock) WHERE matchid = @matchid
 
UPDATE bettrans WITH (ROWLOCK, UPDLOCK)
SET
    ruben = 0, status = 'running', statusID = 0,
    winlost = 0, awinlost = 0, mwinlost = 0, swinlost = 0,
    playercomm = 0, comm = 0, acomm = 0, scomm = 0
WHERE matchid = @matchid
	and bettype = 10
	--status NOT IN ('running','waiting','void','reject')
	    and statusID NOT IN (0,1,102,101)
 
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
 
----
-- Add Negative Balance into BalanceNegative table
----
INSERT INTO [bodb02].[dbo].[BalanceNegative]
           ([ExecDate]
           ,[MatchID]
           ,[ActionID]
           ,[GroupID]
           ,[CustID]
           ,[Balance]
           ,[StatusID]
           ,[Remark])
SELECT   GETDATE()
        ,@MatchID
        ,103 --Undo settle
        ,3  --outright settlement
        ,CustID
        ,Balance
        ,0
        ,NULL
FROM    #Balance WITH (NOLOCK)
WHERE   Increased = 0
                 
---------------------------------------------------
DROP TABLE #Balance
DROP TABLE #BalanceBefore
DROP TABLE #BalanceAfter        