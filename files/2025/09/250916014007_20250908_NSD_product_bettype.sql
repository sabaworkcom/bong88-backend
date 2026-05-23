use bodb_OLAP

DECLARE @fromdate date, @todate date
select @fromdate = '20250801', @todate = '20250831'

Create table #perf(
	RptYear int
	, RptMonth int
	, bettype int
	, betfromid int
	, sitegroup nvarchar(20)
	, Betcount int
)

declare @rptdate date

WHILE @fromdate <=@todate
BEGIN
	Select @rptdate = dateadd(day,-1,dateadd(month,1,@fromdate))
	insert #perf
	SELECT year(rptdate),month(rptdate)
		, m.bettype
		, betfromid
		, case when dc.custid is not null then 'Licensee' else 'Credit' end 
		, sum(betcount)
	  FROM bodb_OLAP.dbo.[NonSportCube_Fact_BetSummary] m with (Nolock)
	  inner join [NonSportCube_DimProductBettype] bt with (nolock) on m.bettype=bt.Bettype
	  inner join bodb_account..vw_Customer c with (nolock) on c.custid=m.CustID
	  left join bodb_account..vw_Dep_CustSuper dc with (nolock) on dc.custid=c.srecommend
	  where rptdate between @fromdate and @rptdate
	  group by year(rptdate), month(rptdate), m.bettype, betfromid, case when dc.custid is not null then 'Licensee' else 'Credit' end 
	  Select @fromdate = dateadd(day,1,@rptdate)
END

UPDATE yt
SET sitegroup = 'Both'
FROM #perf yt
WHERE EXISTS (
    SELECT 1 
    FROM #perf x 
    WHERE	 x.RptYear = yt.RptYear 
		AND	 x.RptMonth = yt.RptMonth
		AND	 x.bettype = yt.bettype
        AND  x.betfromid = yt.betfromid
        AND  x.sitegroup = 'Credit'
)
AND EXISTS (
    SELECT 1 
    FROM #perf x 
    WHERE	 x.RptYear = yt.RptYear 
		AND	 x.RptMonth = yt.RptMonth
		AND	 x.bettype = yt.bettype
        AND  x.betfromid = yt.betfromid
        AND  x.sitegroup = 'Licensee'
)

select 
	RptYear [Year]
	,RptMonth [Month]
	,bt.ProductGroup
	,bt.Productname
	,bt.BettypeName
	,s.DeviceGroup [Device Type]
	,s.fullname [Device Name]
	,b. sitegroup [Site Group]
	,sum(Betcount) Betcount
from #perf b
left join [NonSportCube_DimProductBettype] bt with (nolock) on b.bettype=bt.Bettype
left join [NonSportCube_DimBetSource] s with (nolock) on s.betfromid=b.betfromid
group by 
	RptYear 
	,RptMonth 
	,bt.ProductGroup
	,bt.productname
	,bt.BettypeName
	,s.DeviceGroup
	,s.fullname 
	,b. sitegroup 
order by 
	RptYear 
	,RptMonth 
	,bt.ProductGroup
	,bt.productname
	,bt.BettypeName
	,s.DeviceGroup
	,s.fullname 
	,b.sitegroup 


drop table  #perf



