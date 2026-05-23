ALTER PROCEDURE [dbo].[Acc_ExecRep_09]
    @ids varchar(max),
    @currency INT,
    @site varchar (20)
AS
SET NOCOUNT ON

IF NOT exists (SELECT TOP 1 1 FROM dbo.sysobjects WHERE name = 'Custinfo') RETURN

declare @string varchar(max), @splitter char(1), @xml XML
select @splitter = ',' ,@string = @ids

SET @XML = N'<root><r>' + REPLACE(@string, @splitter, '</r><r>') + '</r></root>'
declare @res AS TABLE(custid INT)
INSERT INTO @res(custid)
SELECT r.value('.','VARCHAR(12)')
FROM @xml.nodes('//root/r') AS RECORDS(r)
---------------------------------------------

DECLARE @maxbet MONEY, @maxpermatch MONEY, @minbet MONEY, @maxperball MONEY

SELECT  @minbet = CASE WHEN @currency = 3 and @site = '9bet' THEN 1  --USD
					   WHEN @currency = 15 and @site = '9bet' THEN 10  --IDR
					   ELSE 0  END,
		@maxbet = CASE WHEN @currency = 3 and @site = '9bet' THEN 5000  --USD
					   WHEN @currency = 15 and @site = '9bet' THEN 50000  --IDR
					   ELSE 0  END,
		@maxpermatch = CASE WHEN @currency = 3 and @site = '9bet' THEN 10000  --USD
					   WHEN @currency = 15 and @site = '9bet' THEN  100000 --IDR
					   ELSE 0  END,
		@maxperball = CASE WHEN @currency = 3 and @site = '9bet' THEN 10000  --USD
					   WHEN @currency = 15 and @site = '9bet' THEN  100000 --IDR
					   ELSE 0  END
    

IF (@minbet = 0) RETURN
	
		
UPDATE Custinfo WITH (ROWLOCK, UPDLOCK)
SET		maxpermatch = @maxpermatch,
		maxpermatch2 = @maxpermatch,
		maxpermatch3 = @maxpermatch,
		maxpermatch5 = @maxpermatch,
		maxpermatch8 = @maxpermatch,
		maxpermatch10 = @maxpermatch,
		maxpermatch11 = @maxpermatch,
		maxpermatch99 = @maxpermatch,
		maxpermatch99MP = @maxpermatch,
		maxpermatch161 = @maxpermatch, 
		maxperball161 = @maxperball
WHERE custid in (select custid from @res)

IF NOT exists (SELECT TOP 1 1 FROM dbo.sysobjects WHERE name = 'Dep_CustSetting') RETURN

UPDATE  Dep_CustSetting WITH (ROWLOCK, UPDLOCK)
SET		minbet = @minbet,
		maxbet = @maxbet
WHERE custid in (select custid from @res)

IF NOT exists (SELECT TOP 1 1 FROM dbo.sysobjects WHERE name = 'Dep_CustSetting3rd') RETURN

UPDATE  Dep_CustSetting3rd WITH (ROWLOCK, UPDLOCK)
SET		minbet = @minbet,
		maxbet = @maxbet
WHERE custid in (select custid from @res) and sporttype = 161


GO


----------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------
-- Script to execute [Acc_ExecRep_09]

CREATE TABLE #list (custid INT PRIMARY KEY, isfinished bit)

declare @site varchar(20), @currency int

/*
srecommend	currency	username
11092975	3			9betSuperUS$
11093057	15			9betSuperIN
*/   
   
select @site='9bet', @currency=3
--select @site='9bet', @currency=15


INSERT INTO #list (custid, isfinished)
SELECT custid, 0
FROM customer WITH(NOLOCK)
WHERE roleid in (1,2,3,4)
	and srecommend in (
		select custid 
		from dep_custsuper with(nolock)
		where currency = @currency
			and site=@site	
	)


declare @ids varchar(max), @rowcnt int

while (1=1)
begin
	select @ids = ''
	
	update TOP (1000) #list
	set @ids = @ids + case @ids when '' then '' else ',' end + cast(custid as varchar(12))
		,isfinished = 1
	from #list
	where isfinished = 0
	
	select @rowcnt = @@rowcount	

	EXEC [Acc_ExecRep_09] @ids = @ids, @currency = @currency, @site = @site	
	
	if @rowcnt < 1000 RETURN

	WAITFOR DELAY '00:00:01'
end	

DROP TABLE #list



