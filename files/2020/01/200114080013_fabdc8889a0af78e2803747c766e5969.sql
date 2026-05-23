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

SELECT *
INTO #sportsSection
FROM (VALUES ('All', 1, 0)
             ,('Soccer', 2, 1)			 
			 ,('Basketball', 3, 2 )
			 ,('Esport', 4, 43 )
			 ,('Tennis', 5, 5 )
			 ,('OtherSports', 6, -3)
			 ,('Parlay', 7, -2)			 
       ) t1 (SectionName, SectionNumber, sporttype )

DECLARE @i int =1
DECLARE @Sporttype int, 
	@SectionName VARCHAR(50)

CREATE TABLE #tmpLicensee_MTD_SB
(
	SiteID INT,
	site VARCHAR(500),
	LicTO decimal(19,4),
	LicWinloss decimal(19,4),
	RankTO int
)

CREATE TABLE #Lic_Yesterday_SB
(
	SiteID INT,
	site VARCHAR(500),
	LicTO decimal(19,4),
	LicWinloss decimal(19,4)
)


WHILE @i<= 7 --total of sections
BEGIN	
	select top 1 @SectionName=SectionName, @Sporttype=sporttype
	from #sportsSection
	where SectionNumber=@i
	select @i, @SectionName--, @Sporttype
	
	---------------------
	truncate table #tmpLicensee_MTD_SB
	truncate table #Lic_Yesterday_SB
	
	----------------------------------------------------------
	--Section 1: Top Lincesee Margin
	-- Month to date
	-- Licensee view
	INSERT INTO #tmpLicensee_MTD_SB
	(SiteID,site,LicTO, LicWinloss, RankTO)
	select 
		t.SiteID,
		s.site, 	
		sum(CASE WHEN TicketStatus=3 THEN 0 
				WHEN TicketStatus in (12,13) THEN 0.5 
				ELSE 1
				end *  t.MemberTurnover*e.Rate) LicTO,
		-sum(MemberWinloss*e.rate) LicWinloss,
		RANK() OVER (
			order by 
				sum(CASE WHEN TicketStatus=3 THEN 0 
				WHEN TicketStatus in (12,13) THEN 0.5 
				ELSE 1
				end *  t.MemberTurnover*e.Rate) desc, 
				t.siteid
		) RankTO
	
	from FactLADailyWinloss t with(nolock)
		inner join tbl_Site s with(nolock) on t.SiteID = s.siteid
		inner join tbl_Currency_Daily e with(nolock) on t.RptDate = e.ExchangeDate and e.Currency=t.CurrencyID
	WHERE s.isDeposit = 1
		and t.RptDate between @FromDate and @ToDate
		AND t.TicketStatus NOT IN (14)    -- exclude refund
		AND t.CurrencyID <> 20	
		AND ProductID= 10001 --SB
		AND (
			(@Sporttype=0)	--All sports
			or (@SportType= -2 AND bettype in (9,29)) -- parlay
			or (@SportType= -3  AND SportType not in (1,2,5,43)	and bettype not in (9,29)) -- Othersports
			or (@SportType not in (0,-2,-3) AND t.SportType=@Sporttype AND bettype not in (9,29)) -- single top sport
			)

	group by 
		t.SiteID,
		s.site 
	order by LicTO desc
	--select * from #tmpTop50_MTD_SB
	
	INSERT INTO #Lic_Yesterday_SB
	(SiteID,site,LicTO, LicWinloss)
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
		AND (
			(@Sporttype=0)	--All sports
			or (@SportType= -2 AND bettype in (9,29)) -- parlay
			or (@SportType= -3  AND SportType not in (1,2,5,43)	and bettype not in (9,29)) -- Othersports
			or (@SportType not in (0,-2,-3) AND t.SportType=@Sporttype AND bettype not in (9,29)) -- single top sport
			)
	group by 
			t.SiteID,
			s.site 	

	SELECT t.Licensee,
		t.[TO], t.Margin, 
		t.TO2, t.Margin2
	FROM (
		SELECT 
			CASE WHEN T1.RankTO <= 50 THEN t1.site 
			ELSE 'Other Licensees'
			end  as Licensee,			
			sum(isnull(t2.LicTO,0)) as [TO],	
			case when sum(isnull(t2.LicTO,0)) = 0 then 0 else sum(t2.LicWinloss)/sum(t2.LicTO) end Margin,
			sum(isnull(t1.LicTO,0)) AS [TO2],
			case when sum(isnull(t1.LicTO,0)) = 0 then 0 else sum(t1.LicWinloss)/sum(t1.LicTO) end Margin2,
			MIN(t1.RankTO) RankTO
		FROM  
			#tmpLicensee_MTD_SB t1
			LEFT JOIN #Lic_Yesterday_SB t2 on t1.SiteID=t2.SiteID
		GROUP BY 
			CASE WHEN T1.RankTO <= 50 THEN t1.site 
			ELSE 'Other Licensees'
			END 
		UNION ALL

		SELECT 	
			'All Licensees'	Licensee,			
			sum(isnull(t2.LicTO,0)) as [TO],	
			case when sum(isnull(t2.LicTO,0)) = 0 then 0 else sum(t2.LicWinloss)/sum(t2.LicTO) end Margin,
			sum(isnull(t1.LicTO,0)) AS [TO2],
			case when sum(isnull(t1.LicTO,0)) = 0 then 0 else sum(t1.LicWinloss)/sum(t1.LicTO) end Margin2,
			100 AS RankTO 
		FROM  
			#tmpLicensee_MTD_SB t1
			LEFT JOIN #Lic_Yesterday_SB t2 on t1.SiteID=t2.SiteID
	) T
	ORDER BY RankTO	

	-------------------------------------------------------	

	set @i=@i+1
END

drop table #sportsSection
drop table #tmpLicensee_MTD_SB
drop table #Lic_Yesterday_SB


