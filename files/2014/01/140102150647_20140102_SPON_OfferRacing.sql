/*  Update bet setting of Racing for SPON
 https://redmine.nexcel.vn/issues/10306
*/



ALTER PROCEDURE [dbo].[Acc_ExecRep_cust_09]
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

DECLARE @minbet MONEY, @minbet151UK_SA MONEY, @minbet152UK MONEY, 
@maxbet MONEY, @maxbet151UK_SA MONEY , @maxbet152UK MONEY, 
@maxpermatch MONEY,@maxpermatch151UK_SA MONEY, @maxpermatch152UK MONEY

SELECT  @minbet = CASE
                WHEN @currency = 20  and @site = 'spondemo' THEN 5  --UUS
				ELSE 0 END,
		@minbet151UK_SA = Case
				WHEN @currency = 20  and @site = 'spondemo' THEN 10  --UUS
				ELSE 0 END,
		@minbet152UK = Case
				WHEN @currency = 20  and @site = 'spondemo' THEN 0  --UUS
				ELSE 0 END,
		

		@maxbet = CASE
				WHEN @currency = 20  and @site = 'spondemo' THEN 15000  --UUS
				ELSE 0 END,

		@maxbet151UK_SA = CASE
				WHEN @currency = 20  and @site = 'spondemo' THEN 500  --UUS
				ELSE 0 END,
	    @maxbet152UK = CASE
				WHEN @currency = 20 and @site = 'spondemo' THEN 0 --UUS
				ELSE 0 END,
				
				 
        @maxpermatch =  CASE
				WHEN @currency = 20  and @site = 'spondemo' THEN 30000  --UUS
				ELSE 0 END,
        @maxpermatch151UK_SA =  CASE
				WHEN @currency = 20 and @site = 'spondemo' THEN 1500 --UUS
				ELSE 0 END,
		@maxpermatch152UK =  CASE
				WHEN @currency = 20 and @site = 'spondemo' THEN 0 --UUS
				ELSE 0 END
				

IF (@minbet = 0) RETURN
	
UPDATE Custinfo WITH (ROWLOCK,UPDLOCK)
SET maxpermatch151 = @maxpermatch151UK_SA,
	maxpermatch151_OT = @maxpermatch151UK_SA,
	maxPerMatch151_AU = @maxpermatch,
	maxPerMatch152_UK = @maxpermatch152UK,
	maxPerMatch152_AU = @maxpermatch,
	maxPerMatch153_AU = @maxpermatch
WHERE custid IN (SELECT * FROM @res)


IF NOT exists (SELECT TOP 1 1 FROM dbo.sysobjects WHERE name = 'Dep_CustSetting3rd') RETURN

UPDATE Dep_CustSetting3rd WITH(ROWLOCK,UPDLOCK)	
SET maxbet = CASE 
				
				WHEN sporttype = 151 and bettype in (31,32,41,42) THEN @maxbet151UK_SA
				WHEN sporttype = 152 and bettype in (41,42) THEN @maxbet152UK
				ELSE @maxbet End , 
	minbet =Case
				WHEN sporttype = 151 and bettype in (31,32,41,42) THEN @minbet151UK_SA
				WHEN sporttype = 152 and bettype in (41,42) THEN @minbet152UK
				ELSE @minbet End
				 
	WHERE sporttype IN (151,152,153)
		AND bettype IN (31,32,41,42,51,52)
		AND custid IN (select custid from @res)

GO


----------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------
-- Script to execute [Acc_ExecRep_cust_09]

CREATE TABLE #list (custid INT PRIMARY KEY, isfinished bit)

declare @site varchar(20), @currency int 

select @site='spondemo', @currency=20


INSERT INTO #list (custid, isfinished)
SELECT custid, 0
FROM customer WITH(NOLOCK)
WHERE roleid in (1,2,3,4)
	and srecommend in (
		select custid 
		from dep_custsuper with(nolock)
		where currency = @currency
			and site=@site
			and custid = 3233912	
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

	EXEC [Acc_ExecRep_cust_09] @ids = @ids, @currency = @currency, @site = @site	
	
	if @rowcnt < 1000 break

	WAITFOR DELAY '00:00:01'
end	

DROP TABLE #list



