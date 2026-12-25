CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;

	BEGIN TRY
			SET @batch_start_time = GETDATE();
			PRINT  '===================================================='
			PRINT  'Loading the Bronze Layer'
			PRINT  '===================================================='

			PRINT  '------------------------------------------------------'
			PRINT  'Loading the CRM Tables'
			PRINT  '------------------------------------------------------'

			SET  @start_time = GETDATE();

			PRINT '>> Truncating Table  bronze.crm_cust_info'
			TRUNCATE TABLE bronze.crm_cust_info;

			PRINT '>> Inserting the data into Table  bronze.crm_cust_info'
			BULK INSERT bronze.crm_cust_info 
			FROM '\datasets\source_crm\cust_info.csv'
			WITH (
				-- Row Header
				FIRSTROW = 2,

				-- Delimiter of the Fields
				FIELDTERMINATOR = ',',
				ROWTERMINATOR = '0x0a',

				-- Other Checks
				TABLOCK
			);
			SET  @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
			PRINT '>>------------------------'

			-- Sanity check
			SELECT COUNT(*) AS row_count FROM bronze.crm_cust_info;
			--SELECT TOP (10) * FROM bronze.crm_cust_info;

			-----------------------------------------------------------------------------

			SET  @start_time = GETDATE();

			PRINT '>> Truncating Table  bronze.crm_prd_info'
			TRUNCATE TABLE bronze.crm_prd_info;

			PRINT '>> Inserting the data into Table  bronze.crm_prd_info'
			BULK INSERT bronze.crm_prd_info 
			FROM '\datasets\source_crm\prd_info.csv'
			WITH (
				-- Row Header
				FIRSTROW = 2,

				-- Delimiter of the Fields
				FIELDTERMINATOR = ',',
				ROWTERMINATOR = '0x0a',

				-- Other Checks
				TABLOCK
			);

			SET  @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
			PRINT '>>------------------------'

			-- Sanity check
			SELECT COUNT(*) AS row_count FROM bronze.crm_prd_info;
			--SELECT TOP (10) * FROM bronze.crm_prd_info;


			----------------------------------------------------------------

			SET  @start_time = GETDATE();

			PRINT '>> Truncating Table  bronze.crm_sales_details'
			TRUNCATE TABLE bronze.crm_sales_details;

			PRINT '>> Inserting the data into Table  bronze.crm_sales_details'
			BULK INSERT bronze.crm_sales_details 
			FROM '\datasets\source_crm\sales_details.csv'
			WITH (
				-- Row Header
				FIRSTROW = 2,

				-- Delimiter of the Fields
				FIELDTERMINATOR = ',',
				ROWTERMINATOR = '0x0a',

				-- Other Checks
				TABLOCK
			);

			SET  @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
			PRINT '>>------------------------'

			-- Sanity check
			SELECT COUNT(*) AS row_count FROM bronze.crm_sales_details
			--SELECT TOP (10) * FROM bronze.crm_sales_details;

			------------------------------------------------------------------

			PRINT  '------------------------------------------------------'
			PRINT  'Loading the ERP Tables'
			PRINT  '------------------------------------------------------'

			SET  @start_time = GETDATE();
	
			PRINT '>> Truncating Table  bronze.erp_cust_az12'
			TRUNCATE TABLE bronze.erp_cust_az12;

			PRINT '>> Inserting the data into Table  bronze.erp_cust_az12'
			BULK INSERT bronze.erp_cust_az12 
			FROM '\datasets\source_erp\CUST_AZ12.csv'
			WITH (
				-- Row Header
				FIRSTROW = 2,

				-- Delimiter of the Fields
				FIELDTERMINATOR = ',',
				ROWTERMINATOR = '0x0a',

				-- Other Checks
				TABLOCK
			);

			SET  @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
			PRINT '>>------------------------'

			-- Sanity check
			SELECT COUNT(*) AS row_count FROM bronze.erp_cust_az12;
			--SELECT TOP (10) * FROM bronze.erp_cust_az12;

			-------------------------------------------------------------

			SET  @start_time = GETDATE();

			PRINT '>> Truncating Table  bronze.erp_loc_a101'
			TRUNCATE TABLE bronze.erp_loc_a101;

			PRINT '>> Inserting the data into Table  bronze.erp_loc_a101'
			BULK INSERT bronze.erp_loc_a101 
			FROM '\datasets\source_erp\LOC_A101.csv'
			WITH (
				-- Row Header
				FIRSTROW = 2,

				-- Delimiter of the Fields
				FIELDTERMINATOR = ',',
				ROWTERMINATOR = '0x0a',

				-- Other Checks
				TABLOCK
			);

			SET  @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
			PRINT '>>------------------------'

			-- Sanity check
			SELECT COUNT(*) AS row_count FROM bronze.erp_loc_a101;
			--SELECT TOP (10) * FROM bronze.erp_loc_a101;


			-------------------------------------------------------------------

			SET  @start_time = GETDATE();

			PRINT '>> Truncating Table  bronze.erp_px_cat_g1v2'
			TRUNCATE TABLE bronze.erp_px_cat_g1v2;

			PRINT '>> Inserting the data into Table  bronze.erp_px_cat_g1v21'
			BULK INSERT bronze.erp_px_cat_g1v2 
			FROM '\datasets\source_erp\PX_CAT_G1V2.csv'
			WITH (
				-- Row Header
				FIRSTROW = 2,

				-- Delimiter of the Fields
				FIELDTERMINATOR = ',',
				ROWTERMINATOR = '0x0a',

				-- Other Checks
				TABLOCK
			);

			SET  @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
			PRINT '>>------------------------'

			-- Sanity check
			SELECT COUNT(*) AS row_count FROM bronze.erp_px_cat_g1v2;
			--SELECT TOP (10) * FROM bronze.erp_px_cat_g1v2;

			SET @batch_end_time = GETDATE();
			PRINT '================================================================'
			PRINT 'Loading Bronze Layer is Completed';
			PRINT '-- Total Load Duration: ' + CAST (DATEDIFF(second, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' Seconds';
			PRINT '================================================================'
	
	END TRY

		BEGIN CATCH
			PRINT '========================================================================'
			PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER'
			PRINT 'Error Message' + ERROR_MESSAGE();
			PRINT 'Error Message' +CAST (ERROR_NUMBER() AS NVARCHAR);
			PRINT 'Error Message' +CAST (ERROR_STATE() AS NVARCHAR);
			PRINT '========================================================================'
		END CATCH
END