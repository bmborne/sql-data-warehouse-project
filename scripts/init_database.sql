-- CREATE Database 'DataWarehouse'

Use Master;

/*
========================================================================
Create Database and Schemas
========================================================================

Script Purpose:
	This  script creates a new Database named 'DataWarehouse' after checking if it already exists.
	If the Database exists, it is dropped and recreated. Additionally, the script sets up three schemas within the database: 'bronze', 'silver', and 'gold'.

WARNING:
	Running this script will drop the entire "DataWarehouse" database if it exists.
	All data in the database will be permanently deleted. Proceed with caution and  when you have proper backups before running this script.
*/

-- Drop and create the 'DataWarehouse' database

IF EXISTS (SELECT 1 FROM SYS.databases WHERE NAME='DataWarehouse')
BEGIN 
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO

-- Create the "DataWarehouse" database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO


CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO