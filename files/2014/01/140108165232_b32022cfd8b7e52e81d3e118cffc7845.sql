use bodb_licensee
------- Add Mayfair (formerly LDL licensee) to VS report -----
--UPDATE EffectiveDate of VS for Mayfair
BEGIN
	DECLARE @LicenseeName varchar(50) = 'Mayfair', @LicenseeID int
	SELECT @LicenseeID = LicenseeID 
	FROM Licensees WITH (NOLOCK)
	WHERE LicenseeName = @LicenseeName
	
	UPDATE LicenseeProduct3rd WITH (UPDLOCK, ROWLOCK)
	SET EffectiveDate = '2014-01-08'
	WHERE LicenseeID = @LicenseeID AND ProductID = 5
END



