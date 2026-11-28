/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files. 
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None. 
	  This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME
	DECLARE @start_time_bronze DATETIME, @end_time_bronze DATETIME
	BEGIN TRY 
		SET @start_time_bronze = GETDATE()
		PRINT '=============================================='
		PRINT 'Loading Bronze Layer'
		PRINT '=============================================='
	
		PRINT '----------------------------------------------'
		PRINT 'Loading CRM Tables'
		PRINT '----------------------------------------------'

		SET @start_time = GETDATE()
		-- insert data into crm_cust_info table
		PRINT '>> Truncating Table: crm_cust_info'
		TRUNCATE TABLE bronze.crm_cust_info; 

		PRINT '>> Inserting data into table: crm_cust_info'
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\khenson.MDS_WIN_DOMAIN\OneDrive - MULTI DATA SERVICES CORP\Documents (Work PC)\Udemy\SqlBootcamp\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE()
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		-- insert data into crm_prd_info table
		SET @start_time = GETDATE()
		PRINT '>> Truncating Table: crm_prd_info'
		TRUNCATE TABLE bronze.crm_prd_info; 

		PRINT '>> Inserting data into table: crm_prd_info'
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\khenson.MDS_WIN_DOMAIN\OneDrive - MULTI DATA SERVICES CORP\Documents (Work PC)\Udemy\SqlBootcamp\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE()
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		-- insert data into crm_sales_details table
		SET @start_time = GETDATE()
		PRINT '>> Truncating Table: crm_sales_details'
		TRUNCATE TABLE bronze.crm_sales_details;

		PRINT '>> Inserting data into table: crm_sales_details'
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\khenson.MDS_WIN_DOMAIN\OneDrive - MULTI DATA SERVICES CORP\Documents (Work PC)\Udemy\SqlBootcamp\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE()
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '----------------------------------------------'
		PRINT 'Loading ERP Tables'
		PRINT '----------------------------------------------'

		-- insert data into erp_cust_az12 table
		SET @start_time = GETDATE()
		PRINT '>> Truncating Table: erp_cust_az12'
		TRUNCATE TABLE bronze.erp_cust_az12;

		PRINT '>> Inserting data into table: erp_cust_az12'
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\khenson.MDS_WIN_DOMAIN\OneDrive - MULTI DATA SERVICES CORP\Documents (Work PC)\Udemy\SqlBootcamp\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE()
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		-- insert data into erp_cust_loc_a101 table
		SET @start_time = GETDATE()
		PRINT '>> Truncating Table: erp_loc_a101'
		TRUNCATE TABLE bronze.erp_loc_a101;

		PRINT '>> Inserting data into table: erp_loc_a101'
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\khenson.MDS_WIN_DOMAIN\OneDrive - MULTI DATA SERVICES CORP\Documents (Work PC)\Udemy\SqlBootcamp\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE()
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		-- insert data into erp_px_cat_g1v2 table
		SET @start_time = GETDATE()
		PRINT '>> Truncating Table: erp_px_cat_g1v2'
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		PRINT '>> Inserting data into table: erp_px_cat_g1v2'
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\khenson.MDS_WIN_DOMAIN\OneDrive - MULTI DATA SERVICES CORP\Documents (Work PC)\Udemy\SqlBootcamp\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		
		SET @end_time = GETDATE()
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		
		SET @end_time_bronze = GETDATE()
		PRINT '========================================='
		PRINT 'Loading Bronze Layer is Completed'
		PRINT '>> Total Load Duration: ' + CAST(DATEDIFF(second, @start_time_bronze, @end_time_bronze) AS NVARCHAR) + ' seconds';
		PRINT '========================================='
	END TRY
	BEGIN CATCH
		-- CATCH executes if there are errors
		PRINT '========================================='
		PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER'
		PRINT 'Error Message ' + Error_MESSAGE();
		PRINT 'Error Number ' + CAST(Error_Number() AS NVARCHAR);
		PRINT 'Error State ' + CAST(ERROR_STATE() AS NVARCHAR);
		PRINT '========================================='
	END CATCH
END
