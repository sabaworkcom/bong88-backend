SET NOCOUNT ON

--Step 1 : Check data
SELECT b.bettype ,matchid , betteam ,rptDate into #tempfrom bodb_Account.dbo.rptMatch b with (nolock) where rptdate>='01/01/2012' and rptdate<'01/01/2013' AND b.bettype = 9 AND b.matchID NOT IN (1,2,3)select month(rptdate) [Month],count(1) [Total]FROM (select distinct rptdate	from #temp	) tblAgroup by month(rptdate)order by 1select distinct rptdate	from #temporder by 1DROP TABLE #temp


RETURN 


--Step 2: Correct Data
DECLARE
@date datetime, @date2 datetime

SELECT @date = '2012-06-05 00:00:00.000', @date2 = '2012-06-08 00:00:00.000'

if @date2 = -1 set @date2 = @date
set @date2 = DATEADD(day,1,@date2)

--Load bettrans
SELECT null CustomerCategory,b.transid,b.winlostdate,b.betfrom,b.liveindicator,b.bettype,b.custid,b.betteam,
	b.stake,b.actual_stake,b.odds,b.winlost, 
	b.awinlost,
	b.mwinlost+case when b.bettype>30 and b.bettype<50 then b.swinlost else 0 end mwinlost,                     
	case when b.bettype>30 and b.bettype<50 then (winlost-stake)*(1-tpositiontaking-isnull(oddsspread,0)) else b.swinlost end swinlost, 
	acomm, scomm, playercomm, comm, case when b.bettype>30 and b.bettype<50 then 1-isnull(oddsspread,0) else b.tpositiontaking end tpositiontaking, 
	b.spositiontaking,b.mpositiontaking,b.apositiontaking,b.matchid,
	CASE WHEN (b.bettype IN (1, 3, 7, 8, 17, 18, 124, 125) AND abs(b.modds) = 0.25 AND [status] IN('WON','LOSE')) or (b.bettype in (33,43) and [status] <> 'refund' and b.liveawayscore=0) THEN 'HALF ' ELSE '' END + b.status AS [status], 
	srecommend, actualrate, b.currency, 0 ExternalBet,b.recommend,mrecommend,b.actualrate AS transdaterate,b.refno,b.virtualrate,b.transdate,0 isBA,
	livehomescore,liveawayscore,oddsspread, betcheck
INTO #Temp_bettrans
FROM DB06.bodb_Archive.dbo.bettrans_bk AS b WITH (nolock)
WHERE b.winlostdate >= @date
	and b.winlostdate < @date2
	and b.bettype = 9 --SELECT BETTYPE Mix Parlay Only
    AND (b.status NOT IN ('VOID', 'REJECT', 'running','DONE'))

--Assign customer category to each record
update b
set customercategory=case WHEN b.currency=20 or (b.bettype>30 and bettype not between 121 and 999) then 30 else cat.CategoryID end
from #Temp_bettrans b with (nolock)
left join bodb_Account.dbo.view_Customer_Exclusion cat with (nolock) on (b.custid = cat.custid and cat.roleid = 1) or (b.mrecommend= cat.custid and cat.roleid = 3) or (b.recommend= cat.custid and cat.roleid = 2)


--override negative stake for external bets, identify external bets (discontinued)
update #Temp_bettrans set externalbet = 1 where stake < 0

--Change bettypeid for kickoff product
/*
update b
set bettype=18999 --kick-off
from #Temp_bettrans b with (nolock)
inner join bodb_Archive.dbo.match match with (nolock) on b.matchid=match.matchid 
inner join bodb_account.dbo.team h on h.teamid=match.homeid
where b.bettype not in (9,10,18999,31,32,33,41,42,43) and (h.teamname like '%to kick off%' or match.leagueid=1016) --kick-off
*/
--Load bettransm
select transid, custid, transdate, oddsid, hdp1, hdp2, odds, stake, status, winlost, livehomescore, liveawayscore, liveindicator, betteam, creator, refno, comstatus, winlostdate, betfrom, betcheck, checktime, oddsspread, apositiontaking, mpositiontaking, tpositiontaking, awinlost, mwinlost, playerdiscount, discount, adiscount, playercomm, comm, acomm, actualrate, matchid, matchdate, finalodds, isfinish, statuswinlost, ruben, bettype
into #Temp_bettransm
from bodb02.dbo.bettransm with (nolock)
where winlostdate >= @date and winlostdate < @date2

--========================
--perform generate
DELETE FROM bodb_Account.dbo.rptMatch
WHERE rptDate >= @date and rptdate < @date2
AND bettype = 9 --SELECT BETTYPE Mix Parlay Only


INSERT INTO [bodb_Account].[dbo].[rptMatch]
(rptdate, customercategory, halfcurrency, [status], betteam, isLive, bettype, leagueID, matchID,minuteofmatch, teamhomeID, teamawayID, 
matchoutcome, exrisk, stake, odds, WinLostIBC,winlostS, WinLostM, WinLostA, Commission, TurnoverIBC, turnoverS,TurnoverM, TurnoverA, CustomerCount, BetCount,WINlossIBCVirtual,TUrnoverIBCVirtual,CommissionVirtual)

SELECT  
	b.winlostdate rptDate, 
	isnull(b.CustomerCategory,-1),
	case when isnull(b.currency,0) IN (16, 17, 35, 36) then 1 else 0 end halfcurrency,
	isnull(st.statusid,-1) [status],
	case when b.bettype = 9 then isnull(b.livehomescore,1) else isnull(bteam.betteamid,1) end betteam, --Mix Parlay, Live Type
	b.liveindicator, 
	b.bettype,--.typenamee,
	--case c.username when '8rm888' then 1 else 0 end isRM,

--UUS = 20  Test Category = 30
	case when b.bettype = 9 then isnull(bm.leagueid,-1) when b.bettype in (10) or (b.bettype>30 and b.bettype<50) then isnull(o.leagueid,-1) else isnull(match.leagueid,-1) end  leagueid,
	case when b.bettype = 9 then isnull(b.liveawayscore,-1) when b.bettype = 10 or (b.bettype>30 and b.bettype<50) then isnull(b.matchid,-1) else isnull(match.matchid,-1) end  matchid, --Mix Parlay, Sport Type
	isnull(mom.minuteid,0) minuteofmatch,
	case when b.bettype in (9,10) or (b.bettype>30 and b.bettype<50) then isnull(o.homeid,-1) else isnull(match.homeid,-1)  end teamhomeID,
	case when b.bettype in (9,10) or (b.bettype>30 and b.bettype<50) then -1 else isnull(match.awayid,-1) end  teamawayID,

	CASE WHEN bt.half=2 then 
		case when match.hthomescore>match.htawayscore then 1
		  when match.hthomescore<match.htawayscore then 0
		  else -1 end 
	ELSE
		case when match.finalhomescore>match.finalawayscore then 1
		  when match.finalhomescore<match.finalawayscore then 0
		  else -1 end 
	END
		MatchOutcome,
	max(case when (match.exrisk>0 or match.matchcode like '%RBS%') then 1 else 0 end) exrisk,
	sum(stake* b.actualrate ) Stake,
	--sum(CASE WHEN b.betteam <> 'a' and b.betteam <> 'h' then b.stake * b.actualrate * CASE WHEN odds < 0 then abs(b.odds) else 1 end else 0 end) StakeOther,
    avg(CASE when b.odds < 0 then -1/b.odds else b.odds end) Odds,

	sum(-((b.awinlost+b.mwinlost+b.swinlost+b.scomm+(b.winlost - (b.actual_stake  )))* b.actualrate)) WinlossIBC,--netwinloss (after com)
	sum(-(b.swinlost) * b.actualrate) WinlossS,	sum(-(b.mwinlost) * b.actualrate) WinlossM,
	sum(-b.awinlost * b.actualrate) WinlossA,
	sum(-b.scomm * b.actualrate) Commission,
	sum(stake * b.actualrate * (1-b.tpositiontaking) ) turnoverIBC,
	sum(b.stake * b.actualrate * (b.spositiontaking) ) turnoverS,
	sum(b.stake * b.actualrate * (b.mpositiontaking) ) turnoverM,
	sum(b.stake * b.actualrate * (b.apositiontaking) ) turnoverA,
	count(distinct b.custid) CustomerCount,
    count(*) BetCount,
	sum(-((b.awinlost+b.mwinlost+b.swinlost+b.scomm+(b.winlost - (b.actual_stake)))* b.actualrate * isnull(b.virtualrate/b.transdaterate,1))) 	WinlossIBCVirtual,--netwinloss considering % of virtual adjustment setting
	sum(stake * b.actualrate * (1-b.tpositiontaking) * isnull(b.virtualrate/b.transdaterate,1))    	turnoverIBCVirtual,
	sum(-b.scomm * b.actualrate* isnull(b.virtualrate/b.transdaterate,1)) CommissionVirtual
	
FROM
	#Temp_bettrans b with (nolock) 
	LEFT JOIN --Parlay
		(SELECT b.refno,min(m.leagueid) leagueid
		FROM #Temp_bettrans b with (nolock) 
			INNER JOIN bodb_Staging.dbo.match m with (nolock) on m.matchid = b.matchid
		GROUP BY b.refno
		) bm on bm.refno = b.refno and b.bettype = 9
	LEFT JOIN bodb_Account.dbo.tbl_Status st with (nolock) on b.[status] = st.status
	LEFT JOIN bodb_Account.dbo.tbl_betteam bteam with (nolock) on b.betteam = bteam.betteam
	--inner join bodb02.dbo.customer c with (nolock) on b.custid=c.custid and c.roleid = 1
	--inner join bodb02.dbo.exchange e with (nolock) on b.currency=e.exchangeid 
	left join bodb_Staging.dbo.match match with (nolock) on b.matchid=match.matchid 
	left join bodb_account.dbo.tbl_minuteofmatch mom on b.bettype=mom.bettype and b.liveindicator=mom.islive 
			and (mom.start is null or CAST(DATEPART(hour,b.transdate-match.kickofftime)*60 as int)+
					CAST(DATEPART(minute,b.transdate-match.kickofftime) AS INT)-case when b.bettype<7 then 15 else 0 end>=mom.start)
			and (mom.finish is null or CAST(DATEPART(hour,b.transdate-match.kickofftime)*60 as int)+
					CAST(DATEPART(minute,b.transdate-match.kickofftime) AS INT)-case when b.bettype<7 then 15 else 0 end<mom.finish)
	left join bodb_Staging.dbo.outright o with (nolock) on b.matchid=o.matchid and (b.bettype in (10) or (b.bettype>30 and b.bettype<50))
	left join bodb02.dbo.customer ag with (nolock) on b.recommend = ag.custid and ag.roleid = 2
	--left join bodb02.dbo.customer master with (nolock) on c.mrecommend = master.custid and master.roleid = 3
	--left join bodb_Account.dbo.view_Customer_Exclusion cat with (nolock) on (b.custid = cat.custid and cat.roleid = 1) or (b.mrecommend= cat.custid and cat.roleid = 3) or (b.recommend= cat.custid and cat.roleid = 2)
	left join bodb_Account.dbo.tbl_site site with (nolock) on ag.site=site.site
	left join bodb_account.dbo.bettype bt with (nolock) on bt.typeid=b.bettype
GROUP BY
	isnull(b.CustomerCategory,-1),
	case when isnull(b.currency,0) IN (16, 17, 35, 36) then 1 else 0 end,
	isnull(st.statusid,-1),
	b.winlostdate,
	case when b.bettype = 9 then isnull(b.livehomescore,1) else isnull(bteam.betteamid,1) end,
	b.liveindicator, 
	b.bettype,--.typenamee, 
	case when b.bettype = 9 then isnull(bm.leagueid,-1) when b.bettype in (10) or (b.bettype>30 and b.bettype<50) then isnull(o.leagueid,-1) else isnull(match.leagueid,-1) end,
	case when b.bettype = 9 then isnull(b.liveawayscore,-1) when b.bettype = 10 or (b.bettype>30 and b.bettype<50) then isnull(b.matchid,-1) else isnull(match.matchid,-1) end,
	isnull(mom.minuteid,0),	
	case when b.bettype in (9,10) or (b.bettype>30 and b.bettype<50) then isnull(o.homeid,-1) else isnull(match.homeid,-1)  end ,
	case when b.bettype in (9,10) or (b.bettype>30 and b.bettype<50) then -1 else isnull(match.awayid,-1) end  ,
	CASE WHEN bt.half=2 then 
		case when match.hthomescore>match.htawayscore then 1
		  when match.hthomescore<match.htawayscore then 0
		  else -1 end 
	ELSE
		case when match.finalhomescore>match.finalawayscore then 1
		  when match.finalhomescore<match.finalawayscore then 0
		  else -1 end 
	END-- MatchOutcome,

drop table #Temp_bettrans
drop table #Temp_bettransm

