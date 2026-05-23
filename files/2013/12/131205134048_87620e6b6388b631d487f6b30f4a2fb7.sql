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
	SET DisableHRFixedOdds = 1
	WHERE custid IN (SELECT * FROM @res)
		
END
GO




create table #temp (custid int primary key, isfinished bit)

DECLARE @maxCustID INT
SET @maxCustID = xxx

INSERT INTO #temp (custid, isfinished)
SELECT DISTINCT c.custid, 0
FROM custinfo c WITH(NOLOCK)
WHERE srecommend in (
						398615	, --SCM
						726571	, --KBR
						896708	, --KHAH
						1650176	, --MK19
						3543963	, --SG18H
						4181669	, --SG21H
						4383797	, --SG23H
						324557	, --SCHK
						726562	, --KAR
						11776745	, --SCHI
						897682	, --S188H
						998349	, --TH7
						2140377	, --SG7H
						3543954	, --SG17H
						8259601	, --MKM2
						6087132	, --JCM
						398437	, --SGM
						832992	, --SGH
						1441097	, --MK17
						1571609	, --MK13
						2415184	, --MK22
						4253518	, --TH28
						4554012	, --S9H
						5334790	, --SG26H
						7680993	, --SG7M
						395075	, --KMM
						3946147	, --SG19H
						4106468	, --JC9
						5334777	, --SG3M
						394310	, --KSD
						11314815	, --SGRD
						997155	, --MK6
						1164457	, --KDR
						1437908	, --MKS
						9934074	, --SG2T
						3803986	, --JC6
						4487258	, --SG2M
						913628	, --KHBH
						12294019	, --MKS1
						1074884	, --MK11C
						4283155	, --SG22H
						6512733	, --JC10
						7643291	, --SG31H
						997151	, --MK3
						1923414	, --SG4H
						2400612	, --KHDH
						840993	, --SG1H
						997137	, --MK1
						1030116	, --MK9
						4286209	, --TH29
						914842	, --SCAH
						997152	, --MK5
						1927603	, --SG6H
						2800652	, --SG9H
						3202337	, --SG15H
						8453280	, --JC5
						9934055	, --SG1T
						6032952	, --SG27H
						840999	, --SG2H
						997149	, --MK2
						1499545	, --CK18
						3299716	, --SG16H
						6647416	, --TH89
						1238537	, --KER
						1407085	, --MKM
						3158177	, --JC1
						674248	, --KHH
						1731919	, --MK20
						3161673	, --JC7
						5402188	, --THM
						6457243	, --SG28h
						838215	, --SCH
						984326	, --S188AH
						1026354	, --MK8
						1069029	, --KHCH
						1606473	, --MKM1
						1731921	, --MK21
						3237241	, --SG1R
						11485647	, --SG35H
						1074882	, --MK10
						1424150	, --TH88
						1537683	, --KHT
						1985118	, --MK16
						2260222	, --SG8H
						2991691	, --SG13H
						4006429	, --JC3
						8014689	, --SG32H
						877777	, --KMBM
						1419577	, --MK12
						2181729	, --TH25
						8119630	, --SG8M
						507226	, --S188RM
						3715080	, --MKI
						7596459	, --SG6M
						3685888	, --JC8
						4780138	, --SG25H
						7165346	, --SG5M
						7939911	, --SGGT
						727340	, --KMAM
						938136	, --KAT
						1539908	, --MKTB
						2963054	, --SG12H
						3859449	, --JC81
						4127035	, --MK27
						7165270	, --sg29h
						398636	, --SCS
						462612	, --S188R
						726579	, --KCR
						12172555	, --JC82
						1593192	, --CKU
						2285864	, --SCI
						2772842	, --SCBH
						3140232	, --MK23
						9507450	, --sg9m
						10719518	, --SG33H
						399130	, --SGR
						726582	, --KAM
						2959987	, --TH26
						3637466	, --JC2
						7501690	 --sg30h
						)
	AND DisableHRFixedOdds = 0
	AND custid <= @maxCustID

INSERT INTO #temp (custid, isfinished)
SELECT DISTINCT c.custid, 0
FROM custinfo c WITH(NOLOCK)
WHERE mrecommend in (
						591149	, --M188SD
						2765079	 --S188US
					)
	AND DisableHRFixedOdds = 0
	AND custid <= @maxCustID

INSERT INTO #temp (custid, isfinished)
SELECT DISTINCT c.custid, 0
FROM custinfo c WITH(NOLOCK)
WHERE recommend in (5966  --1188RM
					)
AND DisableHRFixedOdds = 0	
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

