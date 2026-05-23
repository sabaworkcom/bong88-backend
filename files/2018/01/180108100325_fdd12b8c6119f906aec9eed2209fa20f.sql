use bodb_CustomerLog

CREATE PROCEDURE Acc_rpt_Weekly_CurrencyUpdatedRate
	@NumberOfUpdates smallint =0 OUTPUT

AS
BEGIN

Declare @checkdate Date --='20180105'
Create table #Rate
(
	Changedate date
	, CurrencyID int
	, CurrencyName varchar(10)
	, IsoCode varchar(10)
	, CurrencyDescription varchar(50)
	, OldRate Float
	, NewRate float
)	

IF @checkdate is null
	Select @checkdate = cast(getdate() as date)

INSERT #Rate
Select @checkdate, u.ExchangeID, e.currency, e.Code, e.Description
		, o.ActualRate, e.actualrate
from UserLog_Exchange u with (Nolock)
join bodb02.dbo.Exchange e with (Nolock) on u.ExchangeID = e.exchangeid
join bodb02.dbo.ExchangeDailyOanda o with (Nolock) on o.ExchangeId = e.exchangeid and o.ExchangeDate = DATEADD(day,-1,@checkdate)
where doing like '%newRMrate%'
and Cast(logdate as date) = @checkdate

Select @NumberOfUpdates = @@ROWCOUNT

Select @NumberOfUpdates

Select * from #Rate
order by CurrencyID

drop table #Rate


END