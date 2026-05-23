--DB061
-- run by vnsas
/*
drop table #BU,#Data,#tbl_betfrom,#temp_casinos,#Data_Final

*/


Declare @fromdate date, @todate date
Select @fromdate = '20250801'
Select @todate =  '20250831'

declare @BalanceUpDay date,@MovebetsDay date 
CREATE table #BU (BalanceUpDay date, MovebetsDay date)
insert into #bu(BalanceUpDay, MovebetsDay)
exec bodb02.dbo.Age_SelBalanceUpDay

select @BalanceUpDay=(select BalanceUpDay from #BU)
select @MovebetsDay=(select MovebetsDay from #BU)
 
 CREATE TABLE #Data (   srecommend INT, productID INT, bettype INT, CustId INT,  
         BetCount INT, CurrencyId INT, Currency NVARCHAR(50)
         ,tableCode NVARCHAR(50), winlostdate date
		 ,betfrom NVARCHAR(10)
         )  
-------------------------------------------  
select * 
into #tbl_betfrom
from DBDW.bodb_account.dbo.tbl_betfrom with (nolock)
-------------------------------------------  
  CREATE TABLE #temp_casinos (
    productid INT,
    sportname NVARCHAR(100),
    refid NVARCHAR(50)
)


INSERT INTO #temp_casinos (productid, sportname, refid)
VALUES
(129, N'Playtech Live', N'PTL_BB'),
(136, N'W Casino', N'WLC_BC'),
(138, N'ON Casino', N'ON_BT'),
(176, N'FGG', N'FGG_GN'),
(228, N'WE Live Casino', N'WE_BT'),
(211, N'Allbet', N'TableCode'),
(159, N'YeeBet', N'TableCode'),
(233, N'WM', N'TableCode'),
(242, N'IBCBet Live Casino', N'TableCode'),
(243, N'AE Sexy', N'TableCode'),
(244, N'SA Gaming', N'TableCode')
----------------------------------------------------------------------------------------------------------------
  INSERT INTO #Data (    srecommend,productID, bettype, CustId,  
          BetCount, CurrencyId ,   
          tableCode ,winlostdate,betfrom
          )  
   
  SELECT  srecommend, productID,b.gameID,  
    b.CustID AS CustID,  
  
    COUNT(CASE WHEN StatusID IN (111,112,113) THEN b.TransId ELSE NULL END) AS BetCount, b.Currency
   ,CASE WHEN transdesc like '%tableCode%' THEN
  CASE
    WHEN CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) = 0
    THEN RIGHT(transdesc, LEN(transdesc) - CHARINDEX('tableCode=', transdesc) - 9)
    ELSE SUBSTRING(
           transdesc,
           CHARINDEX('tableCode=', transdesc) + 10,
           CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) 
             - (CHARINDEX('tableCode=', transdesc) + 10)
         )
  END
  ELSE '' END AS tableCode
	 ,winlostdate,betfrom
  FROM  dbo.BettransLC b WITH (NOLOCK)  
  WHERE
  b.WinlostDate>@MovebetsDay and  b.WinlostDate<=@todate
  and currency<>20
   AND b.statusID IN (111, 112, 113)   
     GROUP BY  b.Currency, b.CustID, srecommend, b.gameID ,productID
	 ,CASE WHEN transdesc like '%tableCode%' THEN
  CASE
    WHEN CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) = 0
    THEN RIGHT(transdesc, LEN(transdesc) - CHARINDEX('tableCode=', transdesc) - 9)
    ELSE SUBSTRING(
           transdesc,
           CHARINDEX('tableCode=', transdesc) + 10,
           CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) 
             - (CHARINDEX('tableCode=', transdesc) + 10)
         )
  END
  ELSE '' END
	 ,winlostdate,betfrom
-------------------------------------------------------------------------------------------------------------------------------------------------------
  INSERT INTO #Data (    srecommend, productID,bettype, CustId,  
          BetCount, CurrencyId ,   
         tableCode ,winlostdate,betfrom
          )  
   
  SELECT srecommend, productID,b.gameID,  
    b.CustID AS CustID,  
  
    COUNT(CASE WHEN StatusID IN (111,112,113) THEN b.TransId ELSE NULL END) AS BetCount
	, b.Currency
   ,CASE WHEN transdesc like '%tableCode%' THEN
  CASE
    WHEN CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) = 0
    THEN RIGHT(transdesc, LEN(transdesc) - CHARINDEX('tableCode=', transdesc) - 9)
    ELSE SUBSTRING(
           transdesc,
           CHARINDEX('tableCode=', transdesc) + 10,
           CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) 
             - (CHARINDEX('tableCode=', transdesc) + 10)
         )
  END
  ELSE '' END AS tableCode
	 ,winlostdate,betfrom
  FROM  dbo.BettransLC14 b WITH (NOLOCK)  
  WHERE
  winlostdate BETWEEN @BalanceUpDay and @ToDate
   
   AND b.statusID IN (111, 112, 113)   
   and currency<>20
     GROUP BY  b.Currency, b.CustID, srecommend, b.gameID  ,productID
	 ,CASE WHEN transdesc like '%tableCode%' THEN
  CASE
    WHEN CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) = 0
    THEN RIGHT(transdesc, LEN(transdesc) - CHARINDEX('tableCode=', transdesc) - 9)
    ELSE SUBSTRING(
           transdesc,
           CHARINDEX('tableCode=', transdesc) + 10,
           CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) 
             - (CHARINDEX('tableCode=', transdesc) + 10)
         )
  END
  ELSE '' END
	 ,winlostdate,betfrom
----------------------------------------------------------------------------------------------------------------------------------


WHILE @fromdate < @BalanceUpDay
BEGIN

  INSERT INTO #Data (    srecommend, productID,bettype, CustId,  
          BetCount, CurrencyId ,   
         tableCode ,winlostdate,betfrom
          )  
   
  SELECT  srecommend, productID,b.gameID,  
    b.CustID AS CustID,  
  
    COUNT(CASE WHEN StatusID IN (111,112,113) THEN b.TransId ELSE NULL END) AS BetCount, b.Currency
    ,CASE WHEN transdesc like '%tableCode%' THEN
  CASE
    WHEN CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) = 0
    THEN RIGHT(transdesc, LEN(transdesc) - CHARINDEX('tableCode=', transdesc) - 9)
    ELSE SUBSTRING(
           transdesc,
           CHARINDEX('tableCode=', transdesc) + 10,
           CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) 
             - (CHARINDEX('tableCode=', transdesc) + 10)
         )
  END
  ELSE '' END AS tableCode
  ,winlostdate,betfrom
  FROM  DB061.bodb_archive.dbo.BettransLC_bk b WITH (NOLOCK)  
  WHERE
  b.WinlostDate = @fromdate
   
   AND b.statusID IN (111, 112, 113)   
   and currency<>20
     GROUP BY  b.Currency, b.CustID, srecommend, b.gameID  ,productID
	 ,CASE WHEN transdesc like '%tableCode%' THEN
  CASE
    WHEN CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) = 0
    THEN RIGHT(transdesc, LEN(transdesc) - CHARINDEX('tableCode=', transdesc) - 9)
    ELSE SUBSTRING(
           transdesc,
           CHARINDEX('tableCode=', transdesc) + 10,
           CHARINDEX('*', transdesc + '*', CHARINDEX('tableCode=', transdesc)) 
             - (CHARINDEX('tableCode=', transdesc) + 10)
         )
  END
  ELSE '' END 
	 ,winlostdate,betfrom

     Select @fromdate = dateadd(DAY,1,@fromdate)

END 
   -----------------------------

SELECT  year(winlostdate) [Year] 
,month(winlostdate) [Month]
,s.SportName [Product Name]
,bt.typenamee [Game Type]
,case when ca.refid='tablecode' then b.tableCode else isnull(re.resource_en,'') end [Table]
,bf.devicegroup [Device Type]
,bf.fullname [Device Name]
,case when su.custid is not null then 'Licensee' else 'Credit' end [Site Group]
,SUM(b.BetCount) AS BetCount   
INTO #Data_Final
FROM #Data b   
inner join sports s with (nolock) on s.SportType=b.productID
inner join bettype bt with (nolock) on bt.typeid=b.bettype
left join #tbl_betfrom bf on bf.betfrom=b.betfrom
left join #temp_casinos ca on ca.productid=b.productID
left join  Refresource   re with (nolock) on re.refid=ca.refid and b.tableCode=re.Resourceid 
left join Dep_CustSuper su with (nolock) on su.custid=b.srecommend
 group by month(winlostdate)
,year(winlostdate)
,s.SportName
,bt.typenamee 
,case when ca.refid='tablecode' then b.tableCode else isnull(re.resource_en,'') end
,bf.devicegroup 
,bf.fullname
,case when su.custid is not null then 'Licensee' else 'Credit' end 
 order by year(winlostdate)
,month(winlostdate)
,s.SportName
,bt.typenamee 
,case when ca.refid='tablecode' then b.tableCode else isnull(re.resource_en,'') end
,bf.devicegroup 
,bf.fullname
,case when su.custid is not null then 'Licensee' else 'Credit' end 

UPDATE yt
SET [Site Group] = 'Both'
FROM #Data_Final yt
WHERE EXISTS (
    SELECT 1 
    FROM #Data_Final x 
    WHERE	 x.[Year] = yt.[Year] 
		AND	 x.[Month] = yt.[Month]
		AND	 x.[Game Type] = yt.[Game Type]
        AND x.[Product Name] = yt.[Product Name]
        AND x.[Table] = yt.[Table]
        AND x.[Device Type] = yt.[Device Type]
        AND x.[Device Name] = yt.[Device Name]
        AND x.[Site Group] = 'Credit'
)
AND EXISTS (
    SELECT 1 
    FROM #Data_Final x 
    WHERE	 x.[Year] = yt.[Year] 
		AND	 x.[Month] = yt.[Month]
		AND	 x.[Game Type] = yt.[Game Type]
        AND x.[Product Name] = yt.[Product Name]
        AND x.[Table] = yt.[Table]
        AND x.[Device Type] = yt.[Device Type]
        AND x.[Device Name] = yt.[Device Name]
        AND x.[Site Group] = 'Licensee'
)

select [Year]
,[Month]
,[Product Name]
,[Game Type]
,[Table]
,[Device Type]
,[Device Name]
,[Site Group]
,sum(BetCount) [BetCount]
from #Data_Final
group by  [Year]
,[Month]
,[Product Name]
,[Game Type]
,[Table]
,[Device Type]
,[Device Name]
,[Site Group]
order by [Year]
,[Month]
,[Product Name]
,[Game Type]
,[Table]
,[Device Type]
,[Device Name]
,[Site Group]


drop table #BU,#Data,#tbl_betfrom,#temp_casinos,#Data_Final