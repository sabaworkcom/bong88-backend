USE [bodb02]
GO
CREATE PROCEDURE [dbo].[Acc_Rpt_ForexWinLossByCurrency]
	@f_date smalldatetime,
	@t_date smalldatetime
AS

/*	Creator: Viet @ 20160720	
	Task: Get forex WL, break-down by currency
	DB: DB06.bodb02
		
	Revisions:		

*/
BEGIN	
	SET NOCOUNT ON		
	
	declare @CustIDs as table (custid int primary key, username varchar(50))
	INSERT INTO @CustIDs (custid, username) values(7213887, 'PHL-Forex G/(L)')
	INSERT INTO @CustIDs (custid, username) values(7214025, 'VNM-Forex G/(L)')
	INSERT INTO @CustIDs (custid, username) values(7214120, 'MYS-Forex G/(L)')
	--INSERT INTO @CustIDs (custid, username) values(8072970, 'TWN-Forex G/(L)')

	DECLARE @BalanceUpDay smalldatetime

	SELECT TOP 1 @BalanceUpDay = winlostdate
	FROM Bettrans WITH(NOLOCK)
	WHERE matchid = 0 and bettype = 20000 and custid < 10

	DECLARE @temp_date smalldatetime = @t_date
	IF @t_date >= @BalanceUpDay SET @temp_date = DATEADD(dd, -1, @BalanceUpDay)

	CREATE TABLE #data (username varchar(50), winlostdate smalldatetime, refno bigint, exchangeid int, winloss money)

	;WITH r as (
		select winlostdate, c.username, refno, SUM(winlost-actual_stake) as winloss
		from DBAGE.bodb_summary.dbo.transfer_fi b with(nolock) 
			INNER JOIN @CustIDs c on b.custid = c.custid
		where winlostdate between @f_date and @temp_date		
			and refno NOT IN (select refno from DBAGE.bodb_summary.dbo.transfer_fi with(nolock) where winlostdate between @f_date and @temp_date and custid = 7687555) -- mwl
		GROUP BY winlostdate, c.username, refno, bettype
	)
	INSERT INTO #data (winlostdate, username, refno, exchangeid, winloss)
	SELECT b.winlostdate, r.username, b.refno, ISNULL(NULLIF(MAX(CASE WHEN currency = 2 THEN 0 ELSE currency END),0),2) exchangeid, winloss
	FROM DBAGE.bodb_summary.dbo.transfer_fi b with(nolock)
		INNER JOIN r ON b.refno = r.refno
	GROUP BY b.winlostdate, r.username, b.refno, winloss


	IF @f_date < @BalanceUpDay
	BEGIN
		SET @temp_date = @BalanceUpDay
		
		;WITH r as (
			select winlostdate, c.username, refno, SUM(winlost-actual_stake) as winloss
			from dbo.bettrans b with(nolock) 
				INNER JOIN @CustIDs c on b.custid = c.custid
			where matchid = 0
				and bettype = 21003
				and winlostdate between @temp_date and @t_date		
				and refno NOT IN (select refno from bettrans with(nolock) where matchid = 0 and bettype = 21003 and custid = 7687555) -- mwl
			GROUP BY winlostdate, c.username, refno
		)
		INSERT INTO #data (winlostdate, username, refno, exchangeid, winloss)
		SELECT b.winlostdate, r.username, b.refno, ISNULL(NULLIF(MAX(CASE WHEN currency = 2 THEN 0 ELSE currency END),0),2) exchangeid, winloss
		FROM dbo.bettrans b with(nolock)
			INNER JOIN r ON b.refno = r.refno
		WHERE matchid = 0 and bettype = 21003
		GROUP BY b.winlostdate, r.username, b.refno, winloss
	END

	SELECT username, datepart(year, winlostdate) 'year', datepart(month, winlostdate) 'month', e.currency, SUM(winloss) winloss
	FROM #data d	
		inner join bodb02.dbo.Exchange e ON d.exchangeid = e.exchangeid
	group by username, datepart(year, winlostdate), datepart(month, winlostdate), e.currency
	ORDER BY username, 'year', 'month', currency

	drop table #data
END