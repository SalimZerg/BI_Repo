---1 Create dwh_northwind DB:
USE [master]
GO

IF  EXISTS (SELECT name FROM sys.databases WHERE name = N'dwh_northwind')
  BEGIN
     -- Close connections to the DW_College database 
    ALTER DATABASE dwh_northwind SET  SINGLE_USER WITH ROLLBACK IMMEDIATE
    DROP DATABASE dwh_northwind
  END
GO

CREATE DATABASE dwh_northwind ON  PRIMARY 
( NAME = N'dwh_northwind'
, FILENAME = N'C:\SSIS_manip\TP2\db\dwh_northwind.mdf' )
 LOG ON 
( NAME = N'DW_WeatherTracker_log'
, FILENAME = N'C:\SSIS_manip\TP2\db\dwh_northwind.LDF' )
GO