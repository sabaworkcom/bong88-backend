DECLARE @fromdate datetime, @todate datetime
SELECT @fromdate = '2013-4-1', @todate = '2013-5-1'

--drop table #temp
select winlostdate, transdate, bettype, matchid, hdp1, hdp2,
	-(winlost-actual_stake+awinlost+mwinlost+swinlost+scomm)*virtualrate Winloss,
	CASE WHEN status='DRAW' THEN 0
       WHEN (status IN('WON','LOSE') and abs(modds) = 0.25) THEN 0.5
       ELSE 1
     END * stake*(1-tpositiontaking)*virtualrate Turnover
into #temp from bodb_archive.dbo.bettrans_bk b WITH (nolock)
WHERE  winlostdate >= @fromdate
       AND winlostdate < @todate
       AND b.liveindicator = 1
       AND b.bettype IN (1, 3 )
	   AND currency <> 20
       AND recommend <> 52466	
/*
CREATE NONCLUSTERED INDEX [#IX_matchid] ON [#temp]
(
	matchid,
	bettype,
	hdp1,
	hdp2
)*/
--select * from #temp where turnover = 0

delete #temp 
where matchid IN(select matchid from match_bk with (nolock) where sporttype <> 1)
	or turnover = 0

SELECT b.winlostdate                              [Date],
       ltrim(rtrim(l.leaguename))                           League,
		hdp1, hdp2,
       'Winloss IBC Virtual'                  Data,
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 0 and 15
                  AND b.bettype = 1
                   THEN winloss
             ELSE NULL
           END)                               [Handicap minute 0-15],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 15 and 30
                  AND b.bettype = 1
                   THEN winloss
             ELSE NULL
           END)                               [Handicap minute 15-30],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 30 and 45
                  AND b.bettype = 1
                   THEN winloss
             ELSE NULL
           END)                               [Handicap minute 30-45],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 45 and 60
                  AND b.bettype = 1
                   THEN winloss
             ELSE NULL
           END)                               [Handicap minute 45-60],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 60 and 75
                  AND b.bettype = 1
                   THEN winloss
             ELSE NULL
           END)                               [Handicap minute 60-75],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 75 and 80
                  AND b.bettype = 1
                   THEN winloss
             ELSE NULL
           END)                               [Handicap minute 75-80],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 80 and 85
                  AND b.bettype = 1
                   THEN winloss
             ELSE NULL
           END)                               [Handicap minute 80-85],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) > 85
                  AND b.bettype = 1
                   THEN winloss
             ELSE NULL
           END)                               [Handicap minute 86-End],


       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 0 and 10
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 0-10],

       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 10 and 20
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 10-20],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 20 and 30
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 20-30],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 30 and 40
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 30-40],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 40 and 50
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 40-50],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 50 and 60
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 50-60],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 60 and 70
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 60-70],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 70 and 75
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 70-75],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 75 and 80
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 75-80],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 80 and 85
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 80-85],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) > 85
                  AND b.bettype = 3
                   THEN winloss
             ELSE NULL
           END)                               [Over/Under minute 86-End],
       Sum(winloss) [All]
FROM   #temp b WITH (nolock)
       LEFT JOIN bodb_archive.dbo.match_bk m WITH (nolock) ON b.matchid = m.matchid
       LEFT JOIN bodb02.dbo.league l WITH (nolock) ON m.leagueid = l.leagueid
GROUP  BY b.winlostdate,
          l.leaguename,
		hdp1, hdp2
UNION ALL
SELECT b.winlostdate                              [Date],
       l.leaguename                           League,
		hdp1, hdp2,
       'Turnover IBC Virtual'                  Data,
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 0 and 15
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 0-15],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 15 and 30
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 15-30],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 30 and 45
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 30-45],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 45 and 60
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 45-60],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 60 and 75
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 60-75],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 75 and 80
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 75-80],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 80 and 85
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 80-85],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) > 85
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 86-End],


       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 0 and 10
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 0-10],

       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 10 and 20
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 10-20],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 20 and 30
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 20-30],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 30 and 40
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 30-40],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 40 and 50
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 40-50],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 50 and 60
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 50-60],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 60 and 70
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 60-70],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 70 and 75
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 70-75],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 75 and 80
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 75-80],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 80 and 85
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 80-85],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) > 85
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 86-End],
       Sum(Turnover) [All]
FROM   #temp b WITH (nolock)
       LEFT JOIN bodb_archive.dbo.match_bk m WITH (nolock) ON b.matchid = m.matchid
       LEFT JOIN bodb02.dbo.league l WITH (nolock) ON m.leagueid = l.leagueid
GROUP  BY b.winlostdate,
          l.leaguename,
		hdp1, hdp2
UNION ALL
SELECT b.winlostdate                              [Date],
       l.leaguename                           League,
		hdp1, hdp2,
       'Margin %'                  Data,
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 0 and 15
                  AND b.bettype = 1
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 0 and 15
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 0-15],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 15 and 30
                  AND b.bettype = 1
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 15 and 30
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 15-30],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 30 and 45
                  AND b.bettype = 1
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 30 and 45
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 30-45],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 45 and 60
                  AND b.bettype = 1
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 45 and 60
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 45-60],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 60 and 75
                  AND b.bettype = 1
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 60 and 75
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 60-75],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 75 and 80
                  AND b.bettype = 1
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 75 and 80
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 75-80],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 80 and 85
                  AND b.bettype = 1
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 80 and 85
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 80-85],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) > 85
                  AND b.bettype = 1
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) > 85
                  AND b.bettype = 1
                   THEN Turnover
             ELSE NULL
           END)                               [Handicap minute 86-End],


       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 0 and 10
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 0 and 10
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 0-10],

       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 10 and 20
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 10 and 20
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 10-20],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 20 and 30
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 20 and 30
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 20-30],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 30 and 40
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 30 and 40
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 30-40],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 40 and 50
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 40 and 50
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 40-50],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 50 and 60
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 50 and 60
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 50-60],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 60 and 70
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 60 and 70
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 60-70],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 70 and 75
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 70 and 75
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 70-75],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 75 and 80
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 75 and 80
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 75-80],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 80 and 85
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) between 80 and 85
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 80-85],
       Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) > 85
                  AND b.bettype = 3
                   THEN Winloss
             ELSE NULL
           END)/Sum(CASE
             WHEN datediff(minute, kickofftime, transdate) > 85
                  AND b.bettype = 3
                   THEN Turnover
             ELSE NULL
           END)                               [Over/Under minute 86-End],
       Sum(Winloss)/Sum(Turnover) [All]
FROM   #temp b WITH (nolock)
       LEFT JOIN bodb_archive.dbo.match_bk m WITH (nolock) ON b.matchid = m.matchid
       LEFT JOIN bodb02.dbo.league l WITH (nolock) ON m.leagueid = l.leagueid
GROUP  BY b.winlostdate,
          l.leaguename, hdp1, hdp2, hdp1, hdp2
ORDER  BY date,
          league

drop table #temp