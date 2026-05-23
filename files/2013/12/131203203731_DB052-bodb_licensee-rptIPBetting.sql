ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M01]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M01', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M01.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M01]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M01]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-01-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M02]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M02', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M02.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M02]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M02]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-02-28 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M03]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M03', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M03.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M03]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M03]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-03-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M04]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M04', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M04.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M04]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M04]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-04-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M05]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M05', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M05.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M05]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M05]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-05-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M06]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M06', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M06.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M06]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M06]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-06-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M07]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M07', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M07.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M07]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M07]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-07-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M08]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M08', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M08.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M08]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M08]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-08-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M09]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M09', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M09.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M09]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M09]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-09-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M10]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M10', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M10.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M10]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M10]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-10-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M11]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M11', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M11.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M11]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M11]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-11-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_15M12]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_15M12', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_15M12.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_15M12]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_15M12]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2015-12-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M01]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M01', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M01.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M01]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M01]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-01-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M02]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M02', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M02.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M02]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M02]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-02-29 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M03]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M03', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M03.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M03]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M03]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-03-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M04]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M04', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M04.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M04]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M04]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-04-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M05]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M05', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M05.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M05]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M05]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-05-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M06]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M06', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M06.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M06]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M06]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-06-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M07]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M07', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M07.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M07]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M07]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-07-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M08]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M08', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M08.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M08]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M08]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-08-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M09]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M09', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M09.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M09]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M09]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-09-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M10]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M10', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M10.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M10]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M10]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-10-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M11]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M11', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M11.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M11]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M11]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-11-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicIPBetting_16M12]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicIPBetting_16M12', filename ='G:\IBC_DB\bodb_Licensee\rptLicIPBetting\rptLicIPBetting_16M12.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicIPBetting_16M12]
ALTER PARTITION SCHEME ps_rptLicIPBetting_monthly NEXT USED [rptLicIPBetting_16M12]
ALTER PARTITION FUNCTION pf_rptLicIPBetting_monthly() SPLIT RANGE('2016-12-31 23:59:00')
