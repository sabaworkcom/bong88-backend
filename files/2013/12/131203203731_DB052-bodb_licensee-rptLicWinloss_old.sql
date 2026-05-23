ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M01]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M01', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M01.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M01]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M01]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-01-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M02]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M02', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M02.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M02]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M02]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-02-28 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M03]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M03', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M03.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M03]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M03]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-03-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M04]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M04', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M04.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M04]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M04]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-04-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M05]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M05', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M05.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M05]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M05]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-05-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M06]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M06', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M06.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M06]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M06]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-06-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M07]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M07', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M07.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M07]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M07]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-07-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M08]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M08', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M08.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M08]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M08]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-08-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M09]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M09', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M09.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M09]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M09]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-09-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M10]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M10', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M10.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M10]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M10]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-10-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M11]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M11', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M11.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M11]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M11]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-11-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_14M12]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_14M12', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_14M12.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_14M12]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_14M12]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2014-12-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M01]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M01', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M01.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M01]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M01]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-01-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M02]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M02', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M02.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M02]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M02]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-02-28 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M03]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M03', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M03.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M03]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M03]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-03-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M04]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M04', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M04.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M04]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M04]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-04-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M05]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M05', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M05.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M05]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M05]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-05-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M06]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M06', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M06.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M06]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M06]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-06-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M07]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M07', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M07.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M07]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M07]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-07-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M08]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M08', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M08.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M08]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M08]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-08-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M09]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M09', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M09.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M09]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M09]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-09-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M10]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M10', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M10.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M10]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M10]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-10-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M11]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M11', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M11.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M11]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M11]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-11-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_15M12]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_15M12', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_15M12.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_15M12]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_15M12]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2015-12-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M01]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M01', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M01.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M01]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M01]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-01-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M02]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M02', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M02.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M02]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M02]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-02-29 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M03]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M03', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M03.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M03]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M03]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-03-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M04]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M04', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M04.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M04]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M04]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-04-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M05]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M05', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M05.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M05]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M05]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-05-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M06]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M06', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M06.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M06]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M06]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-06-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M07]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M07', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M07.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M07]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M07]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-07-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M08]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M08', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M08.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M08]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M08]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-08-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M09]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M09', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M09.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M09]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M09]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-09-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M10]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M10', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M10.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M10]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M10]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-10-31 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M11]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M11', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M11.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M11]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M11]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-11-30 23:59:00')
ALTER DATABASE bodb_Licensee ADD filegroup [rptLicWinloss_old_16M12]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptLicWinloss_old_16M12', filename ='G:\IBC_DB\bodb_Licensee\rptLicWL_old\rptLicWinloss_old_16M12.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptLicWinloss_old_16M12]
ALTER PARTITION SCHEME ps_rptLicWL_old_monthly NEXT USED [rptLicWinloss_old_16M12]
ALTER PARTITION FUNCTION pf_rptLicWL_old_monthly() SPLIT RANGE('2016-12-31 23:59:00')
