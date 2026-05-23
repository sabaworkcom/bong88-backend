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
DECLARE @minbet MONEY
DECLARE @maxbet MONEY, @maxpermatch MONEY
DECLARE @maxbet2 MONEY, @maxpermatch2 MONEY
DECLARE @maxbet3 MONEY, @maxpermatch3 MONEY


SELECT  @minbet = CASE WHEN @currency = 13 and @site = 'SunGame' THEN 5  --CNY 
					   ELSE 0  END,
		@maxbet3 = CASE WHEN @currency = 13 and @site = 'SunGame' THEN 5000  --CNY 
					   ELSE 0  END,
		@maxpermatch3 = CASE WHEN @currency = 13 and @site = 'SunGame' THEN 15000  --CNY 
					   ELSE 0 END
       

IF (@minbet = 0) RETURN

SELECT @maxbet = (@maxbet3 * 4), @maxpermatch = (@maxpermatch3 * 4)
SELECT @maxbet2 = (@maxbet3 * 2), @maxpermatch2 = (@maxpermatch3 * 2)
		
		
UPDATE Custinfo WITH (ROWLOCK, UPDLOCK)
SET		maxpermatch = @maxpermatch,
		maxpermatch2 = @maxpermatch2,
		maxpermatch3 = @maxpermatch3,
		maxpermatch5 = @maxpermatch3,
		maxpermatch8 = @maxpermatch3,
		maxpermatch10 = @maxpermatch3,
		maxpermatch11 = @maxpermatch3,
		maxpermatch99 = @maxpermatch3,
		maxpermatch99MP = @maxpermatch2
WHERE custid in (select custid from @res)

IF NOT exists (SELECT TOP 1 1 FROM dbo.sysobjects WHERE name = 'Dep_CustSetting') RETURN

UPDATE  Dep_CustSetting WITH (ROWLOCK, UPDLOCK)
SET		minbet = @minbet,
		maxbet = CASE  WHEN sporttype = 1 THEN @maxbet
					   WHEN sporttype = 2 THEN @maxbet2
					   WHEN sporttype = 99 and bettype = 9 THEN @maxbet2
					   ELSE @maxbet3 END
WHERE custid in (select custid from @res)
	
GO
----------------------------
----------------------------

CREATE TABLE #list (custid INT PRIMARY KEY, isfinished bit)

declare @site varchar(20), @currency int
--select @site / @currency
/*
srecommend currency username
4899808		13		SUGSuperRMB 

*/   
   
select @site='SunGame', @currency=13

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



