
/*
======================================================================
Create Database and Schema
======================================================================
Script Purpose - 
	The purpose is to create a new database named 'DataWarehouse', 
	if the database exists it will drop it and recreate it!

Warning - 
	Running this script will drop the database entirely if it exists. 
	All data in the database will be permanently deleted. proceed with caution! 
*/

USE master;
GO

--Drop and recreate the datawarehouse table
IF EXISTS(SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse');
BEGIN
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO

--Create a database 'DataWarehouse'
CREATE DATABASE DataWarehouse;
GO

--Use DataWarehouse
USE DataWarehouse;

--Create schema for each layer
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
