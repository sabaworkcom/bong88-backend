-- sportsbook
	UPDATE custsetting WITH(ROWLOCK,UPDLOCK)
	SET spositiontaking = 0,
		autopositiontaking = 0,
		isautopositiontaking = 0,
		slivepositiontaking = 0,
		autolivepositiontaking = 0,
		isautolivepositiontaking = 0
	WHERE custid = 4751036
	
	-- number game
	UPDATE custsetting3rd WITH(ROWLOCK,UPDLOCK)
	SET spositiontaking = 0,
		autopositiontaking = 0,
		isautopositiontaking = 0,
		slivepositiontaking = 0,
		autolivepositiontaking = 0,
		isautolivepositiontaking = 0
	WHERE custid = 4751036
		AND sporttype = 161

---- update for member
ALTER PROCEDURE [dbo].[Acc_ExecRep_09]	
	@ids varchar(max)
AS
SET NOCOUNT ON

/*
	remove auto PT for master S8BRV2
*/
	
BEGIN
	IF (SELECT COUNT(1) FROM sys.objects WHERE name IN ('custsetting','custsetting3rd') AND type = 'U') <> 2
		RETURN

	DECLARE @res AS TABLE (custid INT)
	DECLARE @splitter CHAR(1), @string VARCHAR(MAX)

	SELECT @splitter = ',', @string = @ids

	IF SUBSTRING (@string, LEN (@string), 1) <> @splitter
		  SET @string= @string+@splitter

	DECLARE @START INT, @word NVARCHAR(4000), @CHARINDEX INT, @i INT
	SET @i=1
	SET @START=1
	SET @CHARINDEX= CHARINDEX( @splitter, @string, @START)
	WHILE (@CHARINDEX <> 0)BEGIN
		SET @word= SUBSTRING( @string, @START, @CHARINDEX - @START)
		SET @START= @CHARINDEX +1
		SET @CHARINDEX= CHARINDEX( @splitter, @string, @START)
		INSERT INTO @res  VALUES(CAST(@word AS INT))
		SET @i=@i+1
	END
	
	-- sportsbook
	UPDATE custsetting WITH(ROWLOCK,UPDLOCK)
	SET spositiontaking = 0,
		autopositiontaking = 0,
		isautopositiontaking = 0,
		slivepositiontaking = 0,
		autolivepositiontaking = 0,
		isautolivepositiontaking = 0
	WHERE custid IN (SELECT * FROM @res)	
	
	-- number game
	UPDATE custsetting3rd WITH(ROWLOCK,UPDLOCK)
	SET spositiontaking = 0,
		autopositiontaking = 0,
		isautopositiontaking = 0,
		slivepositiontaking = 0,
		autolivepositiontaking = 0,
		isautolivepositiontaking = 0
	WHERE custid IN (SELECT * FROM @res)	
		AND sporttype = 161
END

GO

	
DECLARE @maxCustID INT

SET @maxCustID = XXX

create table #temp (custid int primary key, isfinished bit)

-- 16714 rows affected
INSERT INTO #temp (custid, isfinished)
SELECT custid, 0
FROM custinfo WITH(NOLOCK)
WHERE mrecommend = 4751036  --- S8BRV2
AND roleid = 1
AND custid <= @maxCustID 	
				
GO

declare @ids varchar(max), @rowcnt int

while (1=1)
begin
	select @ids = ''
	
	update TOP (5000) #temp
	set @ids = @ids + case @ids when '' then '' else ',' end + cast(custid as varchar(12))
		,isfinished = 1
	from #temp
	where isfinished = 0

	select @rowcnt = @@rowcount	

	EXEC [Acc_ExecRep_09] @ids = @ids

	if @rowcnt < 5000 RETURN

	WAITFOR DELAY '00:00:01'
end