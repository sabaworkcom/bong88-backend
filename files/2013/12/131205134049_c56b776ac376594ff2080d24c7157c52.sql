ALTER PROCEDURE [dbo].[Acc_ExecRep_09]	
	@ids varchar(max)
AS
SET NOCOUNT ON
/*
	update disable HR Fixed Odds product
*/
	
BEGIN
	IF (SELECT COUNT(1) FROM sys.objects WHERE name IN ('custinfo') AND type = 'U') <> 1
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
	
		
	UPDATE custinfo WITH(ROWLOCK,UPDLOCK)
	SET DisableHorseRacing = 1
		, DisableOpenTote = 1
		, Disable151_AU = 1
		, Disable152_UK = 1
		, Disable152_AU = 1
		, Disable153_AU = 1 	
	WHERE custid IN (SELECT * FROM @res)
		
END
GO




create table #temp (custid int primary key, isfinished bit)

DECLARE @maxCustID INT
SET @maxCustID = XXX

INSERT INTO #temp (custid, isfinished)
SELECT DISTINCT c.custid, 0
FROM custinfo c WITH(NOLOCK)
WHERE srecommend in (
						2285864	, --SCI
						2772842	, --SCBH
						194355	, --KH
						391601	, --KRC
						194354	, --KM
						8259601	, --MKM2
						6087132	, --JCM
						840999	, --SG2H
						938136	, --KAT
						4127035	, --MK27
						395075	, --KMM
						2959987	, --TH26
						3637466	, --JC2
						194356	, --KR
						394310	, --KSD
						11314815	, --SGRD
						1238537	, --KER
						1407085	, --MKM
						324557	, --SCHK
						726562	, --KAR
						11776745	, --SCHI
						4286209	, --TH29
						674248	, --KHH
						913628	, --KHBH
						6512733	, --JC10
						3299716	, --SG16H
						6647416	, --TH89
						8453280	, --JC5
						9934055	, --SG1T
						6032952	, --SG27H
						877777	, --KMBM
						2400612	, --KHDH
						1164457	, --KDR
						9934074	, --SG2T
						3803986	, --JC6
						3685888	, --JC8
						4780138	, --SG25H
						398437	, --SGM
						832992	, --SGH
						7939911	, --SGGT
						3161673	, --JC7
						5402188	, --THM
						6457243	, --SG28h
						726571	, --KBR
						896708	, --KHAH
						1537683	, --KHT
						1985118	, --MK16
						2991691	, --SG13H
						4006429	, --JC3
						4106468	, --JC9
						12294019	, --MKS1
						3715080	, --MKI
						399130	, --SGR
						4253518	, --TH28
						4554012	, --S9H
						5334790	, --SG26H
						7680993	, --SG7M
						1069029	, --KHCH
						3237241	, --SG1R
						726579	, --KCR
						12172555	, --JC82
						2181729	, --TH25
						727340	 --KMAM
						)
	AND (	DisableHorseRacing = 0 
			OR DisableOpenTote = 0 
			OR Disable151_AU = 0 
			OR Disable152_UK = 0 
			OR Disable152_AU = 0 
			OR Disable153_AU = 0
		)
	AND custid <= @maxCustID


INSERT INTO #temp (custid, isfinished)
SELECT DISTINCT c.custid, 0
FROM custinfo c WITH(NOLOCK)
WHERE recommend in (5966  --1188RM
					)
	AND (	DisableHorseRacing = 0 
			OR DisableOpenTote = 0 
			OR Disable151_AU = 0 
			OR Disable152_UK = 0 
			OR Disable152_AU = 0 
			OR Disable153_AU = 0
		)
	AND custid <= @maxCustID


GO
declare @ids varchar(max), @rowcnt int
while (1=1)
begin
	select @ids = ''
	
	update TOP (10000) #temp
	set @ids = @ids + case @ids when '' then '' else ',' end + cast(custid as varchar(12))
		,isfinished = 1
	from #temp
	where isfinished = 0
	
	select @rowcnt = @@rowcount	
	
	EXEC [Acc_ExecRep_09] @ids = @ids
	
	IF @rowcnt < 10000 
		BREAK
	WAITFOR DELAY '00:00:01'
END

