/*
 * Time Attendance System
 * Project #27 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, VB.NET
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'AttendanceDB')
BEGIN
    ALTER DATABASE AttendanceDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE AttendanceDB;
END
GO

CREATE DATABASE AttendanceDB
ON PRIMARY
(
    NAME = 'AttendanceDB_Data',
    FILENAME = 'C:\SQLData\AttendanceDB_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'AttendanceDB_Log',
    FILENAME = 'C:\SQLData\AttendanceDB_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE AttendanceDB SET RECOVERY SIMPLE;
ALTER DATABASE AttendanceDB SET AUTO_UPDATE_STATISTICS ON;
GO

USE AttendanceDB;
GO

PRINT 'Database AttendanceDB created successfully';
PRINT 'Project: Time Attendance System';
PRINT 'Description: Employee attendance and overtime automation';
GO
