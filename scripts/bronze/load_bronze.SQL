/*  
===========================================================================================
Stored Procedure: Load Bronze Layer
============================================================================================
Script Purpose:
     loads data from external csv files into bronze schema via 2 process
       TRUNCATE AND (BULK)INSERT

Usage:
EXEC bronze.load_bronze
==============================================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @START_TIME DATETIME, @END_TIME DATETIME, @BATCH_START_TIME DATETIME, @BATCH_END_TIME DATETIME;
	BEGIN TRY
		SET @BATCH_START_TIME = GETDATE()
		PRINT '==============================================';
		PRINT 'LOADING BRONZE LAYER';
		PRINT '==============================================';

		PRINT '-------------------------------------';
		PRINT 'LOADING CRM TABLE';
		PRINT '-------------------------------------';

		SET @START_TIME = GETDATE();
		PRINT'>> TRUNCATING CUST INFO';
		TRUNCATE TABLE BRONZE.CRM_CUST_INFO;

		PRINT'>> INSERTING DATA CUST INFO';
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\pc\Documents\AI\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK 
		);
		SET @END_TIME = GETDATE();
		PRINT'>> LOADING DURATION: ' + CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR) + ' SECONDS ';
		PRINT'--------------------------------------';

		SET @START_TIME = GETDATE();
		PRINT'>> TRUNCATING PRD INFO';
		TRUNCATE TABLE BRONZE.CRM_PRD_INFO;

		PRINT'>> INSERTING DATA PRD INFO';
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\pc\Documents\AI\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK 
		);
		SET @END_TIME = GETDATE();
		PRINT'>> LOADING DURATION: ' + CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR) + ' SECONDS ';
		PRINT'--------------------------------------';

		SET @START_TIME = GETDATE();
		PRINT'>> TRUNCATING SALES DETAILS';
		TRUNCATE TABLE BRONZE.CRM_SALES_DETAILS;

		PRINT'>> INSERTING DATA SALES DETAILS';
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\pc\Documents\AI\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK 
		);
		SET @END_TIME = GETDATE();
		PRINT'>> LOADING DURATION: ' + CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR) + ' SECONDS ';
		PRINT'--------------------------------------';

		PRINT '-------------------------------------';
		PRINT 'LOADING ERP TABLE';
		PRINT '-------------------------------------';

		SET @START_TIME = GETDATE();
		PRINT'>> TRUNCATING CUST AZ';
		TRUNCATE TABLE BRONZE.erp_cust_az12;

		PRINT'>> INSERTING DATA CUST AZ';
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\pc\Documents\AI\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK 
		);
		SET @END_TIME = GETDATE();
		PRINT'>> LOADING DURATION: ' + CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR) + ' SECONDS ';
		PRINT'--------------------------------------';

		SET @START_TIME = GETDATE();
		PRINT'>> TRUNCATING LOC A1';
		TRUNCATE TABLE BRONZE.erp_loc_a101;

		PRINT'>> INSERTING DATA LOC A1';
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\pc\Documents\AI\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK 
		);
		SET @END_TIME = GETDATE();
		PRINT'>> LOADING DURATION: ' + CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR) + ' SECONDS ';
		PRINT'--------------------------------------';

		SET @START_TIME = GETDATE();
		PRINT'>> TRUNCATING PX CAT';
		TRUNCATE TABLE BRONZE.erp_px_cat_g1v2;

		PRINT'>> INSERTING DATA PX CAT';
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\pc\Documents\AI\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK 
		);
		SET @END_TIME = GETDATE();
		PRINT'>> LOADING DURATION: ' + CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR) + ' SECONDS ';
		PRINT'--------------------------------------';

		SET @BATCH_END_TIME = GETDATE()
		PRINT'======================================'
		PRINT'LOADING BRONZE LAYER COMPLETED'
		PRINT' TOTAL LOAD DURATION: ' + CAST(DATEDIFF(SECOND, @BATCH_START_TIME, @BATCH_END_TIME) AS NVARCHAR) + ' SECONDS ';
		PRINT'======================================'

	END TRY
	BEGIN CATCH
		PRINT'==============================================='
		PRINT'ERROR OCCUR DURING LOADING'
		PRINT'ERROR MESSAGE' + ERROR_MESSAGE();
		PRINT'ERROR MESSAGE' + CAST(ERROR_NUMBER()AS NVARCHAR);
		PRINT'ERROR MESSAGE' + CAST(ERROR_STATE()AS NVARCHAR);
		PRINT'==============================================='

	END CATCH
END
