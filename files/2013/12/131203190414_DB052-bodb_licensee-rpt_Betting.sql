ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M01]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M01', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M01.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M01]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M01]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-01-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M02]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M02', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M02.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M02]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M02]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-02-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M03]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M03', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M03.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M03]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M03]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-03-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M04]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M04', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M04.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M04]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M04]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-04-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M05]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M05', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M05.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M05]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M05]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-05-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M06]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M06', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M06.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M06]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M06]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-06-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M07]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M07', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M07.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M07]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M07]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-07-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M08]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M08', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M08.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M08]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M08]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-08-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M09]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M09', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M09.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M09]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M09]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-09-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M10]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M10', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M10.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M10]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M10]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-10-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M11]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M11', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M11.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M11]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M11]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-11-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_14M12]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_14M12', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_14M12.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_14M12]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_14M12]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2014-12-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M01]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M01', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M01.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M01]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M01]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-01-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M02]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M02', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M02.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M02]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M02]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-02-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M03]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M03', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M03.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M03]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M03]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-03-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M04]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M04', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M04.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M04]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M04]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-04-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M05]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M05', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M05.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M05]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M05]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-05-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M06]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M06', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M06.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M06]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M06]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-06-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M07]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M07', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M07.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M07]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M07]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-07-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M08]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M08', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M08.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M08]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M08]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-08-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M09]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M09', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M09.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M09]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M09]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-09-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M10]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M10', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M10.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M10]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M10]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-10-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M11]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M11', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M11.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M11]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M11]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-11-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_15M12]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_15M12', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_15M12.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_15M12]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_15M12]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2015-12-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M01]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M01', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M01.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M01]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M01]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-01-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M02]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M02', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M02.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M02]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M02]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-02-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M03]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M03', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M03.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M03]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M03]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-03-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M04]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M04', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M04.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M04]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M04]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-04-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M05]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M05', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M05.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M05]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M05]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-05-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M06]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M06', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M06.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M06]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M06]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-06-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M07]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M07', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M07.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M07]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M07]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-07-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M08]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M08', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M08.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M08]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M08]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-08-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M09]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M09', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M09.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M09]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M09]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-09-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M10]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M10', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M10.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M10]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M10]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-10-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M11]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M11', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M11.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M11]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M11]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-11-01')
ALTER DATABASE bodb_Licensee ADD filegroup [rptBetting_16M12]
ALTER DATABASE bodb_Licensee ADD FILE (name = 'rptBetting_16M12', filename ='G:\IBC_DB\bodb_Licensee\DW_rpt_Betting\rptBetting_16M12.ndf', SIZE = 1 MB ,FILEGROWTH = 32 MB ) TO filegroup [rptBetting_16M12]
ALTER PARTITION SCHEME ps_rptBetting_monthly NEXT USED [rptBetting_16M12]
ALTER PARTITION FUNCTION pf_rptBetting_monthly() SPLIT RANGE('2016-12-01')
