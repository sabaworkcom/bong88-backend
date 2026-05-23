-- run on DBDW2/bodb_Account
use bodb_Account
go
DECLARE @rptDate AS date = cast( (getdate() -1) as date) --yesterday

--select @rptDate 

DECLARE @FromDate AS DATE,
		@ToDate AS DATE

select @FromDate = DATEADD(month, DATEDIFF(month, 0, @rptDate), 0) -- StartOfMonth	
	, @ToDate =DATEADD(d, -1, DATEADD(m, DATEDIFF(m, 0, @rptDate) + 1, 0)) --end of month

select @rptDate, @FromDate, @ToDate
-- select * from DimProduct where SourceInfo='Licensee'

--SB 
--Month to date
select 'Sport Book'
select top 50 
	t.SiteID,
	s.site, 	
	sum(CASE WHEN TicketStatus=3 THEN 0 
			WHEN TicketStatus in (12,13) THEN 0.5 
			ELSE 1
			end *  t.MemberTurnover*e.Rate) LicTO,
	-sum(MemberWinloss*e.rate) LicWinloss
into #tmpTop50_MTD_SB
from FactLADailyWinloss t with(nolock)
	inner join tbl_Site s with(nolock) on t.SiteID = s.siteid
	inner join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
WHERE s.isDeposit = 1
	and t.RptDate between @FromDate and @ToDate
	AND t.TicketStatus NOT IN (14)    -- exclude refund
	AND t.CurrencyID <> 20	
	AND ProductID= 10001 --SB exclude BA
group by 
	t.SiteID,
	s.site 
order by LicTO desc

;WITH YesterdayData_CTE (SiteID,site,LicTO, LicWinloss)
AS
(
	SELECT 
		t.SiteID,
		s.site, 	
		sum(CASE WHEN TicketStatus=3 THEN 0 
				WHEN TicketStatus in (12,13) THEN 0.5 
				ELSE 1
				end *  t.MemberTurnover*e.Rate) LicTO,
		-sum(MemberWinloss*e.rate) LicWinloss	
	FROM FactLADailyWinloss t with(nolock)
		INNER JOIN tbl_Site s with(nolock) on t.SiteID = s.siteid
		LEFT join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
	WHERE s.isDeposit = 1
		AND t.RptDate = @rptDate
		AND t.TicketStatus NOT IN (14)  -- exclude refund
		AND t.CurrencyID <> 20		
		AND ProductID= 10001 --SB
		AND t.SiteID in (select SiteID from #tmpTop50_MTD_SB)
	group by 
		t.SiteID,
		s.site 	
)

SELECT t1.site as Licensee,		
	isnull(t2.LicTO,0) as [TO2],	
	(case when isnull(t2.LicTO,0) = 0 then 0 else t2.LicWinloss/t2.LicTO end) Margin2,
	isnull(t1.LicTO,0) AS [TO],
	(case when isnull(t1.LicTO,0) = 0 then 0 else t1.LicWinloss/t1.LicTO end) Margin
FROM  
	#tmpTop50_MTD_SB t1
	LEFT JOIN YesterdayData_CTE t2 on t1.SiteID=t2.SiteID
ORDER BY t1.LicTO DESC


--Soccer
--Month to date
select 'Soccer'
select top 50 
	t.SiteID,
	s.site, 	
	sum(CASE WHEN TicketStatus=3 THEN 0 
			WHEN TicketStatus in (12,13) THEN 0.5 
			ELSE 1
			end *  t.MemberTurnover*e.Rate) LicTO,
	-sum(MemberWinloss*e.rate) LicWinloss
into #tmpTop50_MTD_Soccer
from FactLADailyWinloss t with(nolock)
	inner join tbl_Site s with(nolock) on t.SiteID = s.siteid
	inner join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
WHERE s.isDeposit = 1
	and t.RptDate between @FromDate and @ToDate
	AND t.TicketStatus NOT IN (14)    -- exclude refund
	AND t.CurrencyID <> 20
	AND SportType=1 AND bettype not in (9,29) --soccer
	AND ProductID= 10001 --SB
group by 
	t.SiteID,
	s.site 
order by LicTO desc

;WITH YesterdayData_CTE (SiteID,site,LicTO, LicWinloss)
AS
(
	SELECT 
		t.SiteID,
		s.site, 	
		sum(CASE WHEN TicketStatus=3 THEN 0 
				WHEN TicketStatus in (12,13) THEN 0.5 
				ELSE 1
				end *  t.MemberTurnover*e.Rate) LicTO,
		-sum(MemberWinloss*e.rate) LicWinloss	
	FROM FactLADailyWinloss t with(nolock)
		INNER JOIN tbl_Site s with(nolock) on t.SiteID = s.siteid
		LEFT join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
	WHERE s.isDeposit = 1
		AND t.RptDate = @rptDate
		AND t.TicketStatus NOT IN (14)  -- exclude refund
		AND t.CurrencyID <> 20
		AND SportType=1 AND bettype not in (9,29)
		AND ProductID= 10001 --SB
		AND t.SiteID in (select SiteID from #tmpTop50_MTD_Soccer)
	group by 
		t.SiteID,
		s.site 	
)

SELECT t1.site as Licensee,		
	isnull(t2.LicTO,0) as [TO2],	
	(case when isnull(t2.LicTO,0) = 0 then 0 else t2.LicWinloss/t2.LicTO end) Margin2,
	isnull(t1.LicTO,0) AS [TO],
	(case when isnull(t1.LicTO,0) = 0 then 0 else t1.LicWinloss/t1.LicTO end) Margin
FROM  
	#tmpTop50_MTD_Soccer t1
	LEFT JOIN YesterdayData_CTE t2 on t1.SiteID=t2.SiteID
ORDER BY t1.LicTO DESC


--Parlay
--Month to date
select 'Parlay'
select top 50 
	t.SiteID,
	s.site, 	
	sum(CASE WHEN TicketStatus=3 THEN 0 
			WHEN TicketStatus in (12,13) THEN 0.5 
			ELSE 1
			end *  t.MemberTurnover*e.Rate) LicTO,
	-sum(MemberWinloss*e.rate) LicWinloss
into #tmpTop50_MTD_Parlay
from FactLADailyWinloss t with(nolock)
	inner join tbl_Site s with(nolock) on t.SiteID = s.siteid
	inner join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
WHERE s.isDeposit = 1
	and t.RptDate between @FromDate and @ToDate
	AND t.TicketStatus NOT IN (14) -- exclude refund
	AND t.CurrencyID <> 20
	AND bettype in (9,29) -- parlay
	AND ProductID= 10001 -- SB
group by 
	t.SiteID,
	s.site 
order by LicTO desc

;WITH YesterdayData_CTE (SiteID,site,LicTO, LicWinloss)
AS
(
	SELECT 
		t.SiteID,
		s.site, 	

		sum(CASE WHEN TicketStatus=3 THEN 0 
				WHEN TicketStatus in (12,13) THEN 0.5 
				ELSE 1
				end *  t.MemberTurnover*e.Rate) LicTO,

		-sum(MemberWinloss*e.rate) LicWinloss	

	FROM FactLADailyWinloss t with(nolock)
		INNER JOIN tbl_Site s with(nolock) on t.SiteID = s.siteid
		LEFT join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
	WHERE s.isDeposit = 1
		AND t.RptDate = @rptDate
		AND t.TicketStatus NOT IN (14)  -- exclude refund
		AND t.CurrencyID <> 20
		AND bettype in (9,29) -- parlay
		AND ProductID= 10001 --SB
		AND t.SiteID in (select SiteID from #tmpTop50_MTD_Parlay)
	group by 
		t.SiteID,
		s.site 	
)

SELECT t1.site as Licensee,		
	isnull(t2.LicTO,0) as [TO2],	
	(case when isnull(t2.LicTO,0) = 0 then 0 else t2.LicWinloss/t2.LicTO end) Margin2,
	isnull(t1.LicTO,0) AS [TO],
	(case when isnull(t1.LicTO,0) = 0 then 0 else t1.LicWinloss/t1.LicTO end) Margin
FROM  
	#tmpTop50_MTD_Parlay t1
	LEFT JOIN YesterdayData_CTE t2 on t1.SiteID=t2.SiteID
ORDER BY t1.LicTO DESC


--Basketball
--Month to date
select 'Basketball'
select top 50 
	t.SiteID,
	s.site, 	
	sum(CASE WHEN TicketStatus=3 THEN 0 
			WHEN TicketStatus in (12,13) THEN 0.5 
			ELSE 1
			end *  t.MemberTurnover*e.Rate) LicTO,
	-sum(MemberWinloss*e.rate) LicWinloss
into #tmpTop50_MTD_Basketball
from FactLADailyWinloss t with(nolock)
	inner join tbl_Site s with(nolock) on t.SiteID = s.siteid
	inner join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
WHERE s.isDeposit = 1
	and t.RptDate between @FromDate and @ToDate
	AND t.TicketStatus NOT IN (14)    -- exclude refund
	AND t.CurrencyID <> 20	
	AND SportType = 2 and bettype not in (9,29) --Basketball
	AND ProductID= 10001 --SB
group by 
	t.SiteID,
	s.site 
order by LicTO desc

;WITH YesterdayData_CTE (SiteID,site,LicTO, LicWinloss)
AS
(
	SELECT 
		t.SiteID,
		s.site, 	
		sum(CASE WHEN TicketStatus=3 THEN 0 
				WHEN TicketStatus in (12,13) THEN 0.5 
				ELSE 1
				end *  t.MemberTurnover*e.Rate) LicTO,
		-sum(MemberWinloss*e.rate) LicWinloss	
	FROM FactLADailyWinloss t with(nolock)
		INNER JOIN tbl_Site s with(nolock) on t.SiteID = s.siteid
		LEFT join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
	WHERE s.isDeposit = 1
		AND t.RptDate = @rptDate
		AND t.TicketStatus NOT IN (14)  -- exclude refund
		AND t.CurrencyID <> 20
		AND SportType = 2 AND bettype not in (9,29)
		AND ProductID= 10001 --SB
		AND t.SiteID in (select SiteID from #tmpTop50_MTD_Basketball)
	group by 
		t.SiteID,
		s.site 	
)

SELECT t1.site as Licensee,		
	isnull(t2.LicTO,0) as [TO2],	
	(case when isnull(t2.LicTO,0) = 0 then 0 else t2.LicWinloss/t2.LicTO end) Margin2,
	isnull(t1.LicTO,0) AS [TO],
	(case when isnull(t1.LicTO,0) = 0 then 0 else t1.LicWinloss/t1.LicTO end) Margin
FROM  
	#tmpTop50_MTD_Basketball t1
	LEFT JOIN YesterdayData_CTE t2 on t1.SiteID=t2.SiteID
ORDER BY t1.LicTO DESC

--Esport
--Month to date
select 'Esport'
select top 50 
	t.SiteID,
	s.site, 	
	sum(CASE WHEN TicketStatus=3 THEN 0 
			WHEN TicketStatus in (12,13) THEN 0.5 
			ELSE 1
			end *  t.MemberTurnover*e.Rate) LicTO,
	-sum(MemberWinloss*e.rate) LicWinloss
into #tmpTop50_MTD_Esport
from FactLADailyWinloss t with(nolock)
	inner join tbl_Site s with(nolock) on t.SiteID = s.siteid
	inner join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
WHERE s.isDeposit = 1
	and t.RptDate between @FromDate and @ToDate
	AND t.TicketStatus NOT IN (14)    -- exclude refund
	AND t.CurrencyID <> 20	
	AND SportType = 43 and bettype not in (9,29) --Esport
	AND ProductID= 10001 --SB
group by 
	t.SiteID,
	s.site 
order by LicTO desc

;WITH YesterdayData_CTE (SiteID,site,LicTO, LicWinloss)
AS
(
	SELECT 
		t.SiteID,
		s.site, 	
		sum(CASE WHEN TicketStatus=3 THEN 0 
				WHEN TicketStatus in (12,13) THEN 0.5 
				ELSE 1
				end *  t.MemberTurnover*e.Rate) LicTO,
		-sum(MemberWinloss*e.rate) LicWinloss	
	FROM FactLADailyWinloss t with(nolock)
		INNER JOIN tbl_Site s with(nolock) on t.SiteID = s.siteid
		LEFT join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
	WHERE s.isDeposit = 1
		AND t.RptDate = @rptDate
		AND t.TicketStatus NOT IN (14)  -- exclude refund
		AND t.CurrencyID <> 20		
		AND SportType = 43 and bettype not in (9,29) --Esport
		AND ProductID= 10001 --SB
		AND t.SiteID in (select SiteID from #tmpTop50_MTD_Esport)
	group by 
		t.SiteID,
		s.site 	
)

SELECT t1.site as Licensee,		
	isnull(t2.LicTO,0) as [TO2],	
	(case when isnull(t2.LicTO,0) = 0 then 0 else t2.LicWinloss/t2.LicTO end) Margin2,
	isnull(t1.LicTO,0) AS [TO],
	(case when isnull(t1.LicTO,0) = 0 then 0 else t1.LicWinloss/t1.LicTO end) Margin
FROM  
	#tmpTop50_MTD_Esport t1
	LEFT JOIN YesterdayData_CTE t2 on t1.SiteID=t2.SiteID
ORDER BY t1.LicTO DESC


--Tennis
--Month to date
select 'Tennis'
select top 50 
	t.SiteID,
	s.site, 	
	sum(CASE WHEN TicketStatus=3 THEN 0 
			WHEN TicketStatus in (12,13) THEN 0.5 
			ELSE 1
			end *  t.MemberTurnover*e.Rate) LicTO,
	-sum(MemberWinloss*e.rate) LicWinloss
into #tmpTop50_MTD_Tennis
from FactLADailyWinloss t with(nolock)
	inner join tbl_Site s with(nolock) on t.SiteID = s.siteid
	inner join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
WHERE s.isDeposit = 1
	and t.RptDate between @FromDate and @ToDate
	AND t.TicketStatus NOT IN (14)    -- exclude refund
	AND t.CurrencyID <> 20	
	AND SportType = 5 and bettype not in (9,29) --Tennis
	AND ProductID= 10001 --SB
group by 
	t.SiteID,
	s.site 
order by LicTO desc

;WITH YesterdayData_CTE (SiteID,site,LicTO, LicWinloss)
AS
(
	SELECT 
		t.SiteID,
		s.site, 	
		sum(CASE WHEN TicketStatus=3 THEN 0 
				WHEN TicketStatus in (12,13) THEN 0.5 
				ELSE 1
				end *  t.MemberTurnover*e.Rate) LicTO,
		-sum(MemberWinloss*e.rate) LicWinloss	
	FROM FactLADailyWinloss t with(nolock)
		INNER JOIN tbl_Site s with(nolock) on t.SiteID = s.siteid
		LEFT join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
	WHERE s.isDeposit = 1
		AND t.RptDate = @rptDate
		AND t.TicketStatus NOT IN (14)  -- exclude refund
		AND t.CurrencyID <> 20		
		AND SportType = 5 and bettype not in (9,29) --Tennis
		AND ProductID= 10001 --SB
		AND t.SiteID in (select SiteID from #tmpTop50_MTD_Tennis)
	group by 
		t.SiteID,
		s.site 	
)

SELECT t1.site as Licensee,	
	isnull(t2.LicTO,0) as [TO2],	
	(case when isnull(t2.LicTO,0) = 0 then 0 else t2.LicWinloss/t2.LicTO end) Margin2,
	isnull(t1.LicTO,0) AS [TO],
	(case when isnull(t1.LicTO,0) = 0 then 0 else t1.LicWinloss/t1.LicTO end) Margin
FROM  
	#tmpTop50_MTD_Tennis t1
	LEFT JOIN YesterdayData_CTE t2 on t1.SiteID=t2.SiteID
ORDER BY t1.LicTO DESC


--OtherSports
--Month to date
select 'OtherSports'
select top 50 
	t.SiteID,
	s.site, 	
	sum(CASE WHEN TicketStatus=3 THEN 0 
			WHEN TicketStatus in (12,13) THEN 0.5 
			ELSE 1
			end *  t.MemberTurnover*e.Rate) LicTO,
	-sum(MemberWinloss*e.rate) LicWinloss
into #tmpTop50_MTD_OtherSports
from FactLADailyWinloss t with(nolock)
	inner join tbl_Site s with(nolock) on t.SiteID = s.siteid
	inner join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
WHERE s.isDeposit = 1
	and t.RptDate between @FromDate and @ToDate
	AND t.TicketStatus NOT IN (14)    -- exclude refund
	AND t.CurrencyID <> 20	
	AND SportType not in (1,2,5,43)	and bettype not in (9,29) -- Othersports
	AND ProductID= 10001 --SB	 
group by 
	t.SiteID,
	s.site 
order by LicTO desc

;WITH YesterdayData_CTE (SiteID,site,LicTO, LicWinloss)
AS
(
	SELECT 
		t.SiteID,
		s.site, 	
		sum(CASE WHEN TicketStatus=3 THEN 0 
				WHEN TicketStatus in (12,13) THEN 0.5 
				ELSE 1
				end *  t.MemberTurnover*e.Rate) LicTO,
		-sum(MemberWinloss*e.rate) LicWinloss	
	FROM FactLADailyWinloss t with(nolock)
		INNER JOIN tbl_Site s with(nolock) on t.SiteID = s.siteid
		LEFT join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
	WHERE s.isDeposit = 1
		AND t.RptDate = @rptDate
		AND t.TicketStatus NOT IN (14)  -- exclude refund
		AND t.CurrencyID <> 20		
		AND SportType not in (1,2,5,43)	and bettype not in (9,29) -- Othersports
		AND ProductID= 10001 --SB
		AND t.SiteID in (select SiteID from #tmpTop50_MTD_OtherSports)
	group by 
		t.SiteID,
		s.site 	
)

SELECT t1.site as Licensee,		
	isnull(t2.LicTO,0) as [TO2],	
	(case when isnull(t2.LicTO,0) = 0 then 0 else t2.LicWinloss/t2.LicTO end) Margin2,
	isnull(t1.LicTO,0) AS [TO],
	(case when isnull(t1.LicTO,0) = 0 then 0 else t1.LicWinloss/t1.LicTO end) Margin
FROM  
	#tmpTop50_MTD_OtherSports t1
	LEFT JOIN YesterdayData_CTE t2 on t1.SiteID=t2.SiteID
ORDER BY t1.LicTO DESC


drop table  #tmpTop50_MTD_Soccer
drop table  #tmpTop50_MTD_Parlay
drop table  #tmpTop50_MTD_Basketball
drop table  #tmpTop50_MTD_Esport
drop table  #tmpTop50_MTD_Tennis
drop table  #tmpTop50_MTD_OtherSports
drop table  #tmpTop50_MTD_SB