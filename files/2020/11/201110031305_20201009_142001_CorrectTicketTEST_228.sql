/*<info serverAlias="DBTXN-bodb02" executers="" viewers="" isFunction="0"></info>*/
/*
	Created: 20201009@Helen
	Task: Correct Data for bettype 228, match test 
	DB: DBTXN/bodb02
*/
UPDATE	b
	SET 
		ruben = 0
		,STATUS = 'running'
		,statusID = 0
		,winlost = 0
		,awinlost = 0
		,mwinlost = 0
		,swinlost = 0
		,playercomm = 0
		,comm = 0
		,acomm = 0
		,scomm = 0
		,statuswinlost = NULL
		,modds = 1
FROM dbo.bettrans b  WITH (ROWLOCK, UPDLOCK) 
WHERE b.matchid = 39033555 
	AND b.transid IN (110090763967,110090765620,110090767134,110090768814)