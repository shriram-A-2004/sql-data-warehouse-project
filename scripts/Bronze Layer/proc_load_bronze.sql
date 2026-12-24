
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
DECLARE @start_time DATETIME , @end_time DATETIME, @batch_start_time DATETIME , @batch_end_time DATETIME;
   BEGIN TRY
PRINT '=================================';
PRINT 'Loading bronze layer';
PRINT '=================================';

PRINT '---------------------------------';
PRINT 'Loading CRM Table';
PRINT '---------------------------------';

SET @batch_start_time = GETDATE();
SET @start_time = GETDATE();
PRINT 'Truncating the table:  bronze.crm_cust_info';
TRUNCATE TABLE bronze.crm_cust_info
PRINT 'Inserting the table:  bronze.crm_cust_info'
BULK INSERT bronze.crm_cust_info
FROM 'C:\data science\SQL\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
WITH
(
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);
SET @end_time = GETDATE();
PRINT '>> LOADING DURATION:' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + 'seconds'; 


SET @start_time = GETDATE();
PRINT 'Truncting the table:  bronze.crm_prd_info';
TRUNCATE TABLE bronze.crm_prd_info
PRINT 'Inserting the table:  bronze.crm_prd_info'
BULK INSERT bronze.crm_prd_info
FROM 'C:\data science\SQL\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
WITH
(
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);
SET @end_time = GETDATE();
PRINT '>> LOADING DURATION:' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + 'seconds'; 


SET @start_time = GETDATE();
PRINT 'Truncing the table:  bronze.crm_sales_detail';
TRUNCATE TABLE bronze.crm_sales_details
PRINT 'Inserting the table:  bronze.crm_sales_detail'
BULK INSERT bronze.crm_sales_details
FROM 'C:\data science\SQL\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
WITH
(
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);
SET @end_time = GETDATE();
PRINT '>> LOADING DURATION:' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + 'seconds'; 



PRINT '---------------------------------';
PRINT 'Loading ERP Table';
PRINT '---------------------------------';


SET @start_time = GETDATE();
PRINT 'Truncating the table: bronze.erp_loc_a101';
TRUNCATE TABLE bronze.erp_loc_a101

PRINT 'Insert the table: bronze.erp_loc_a101'
BULK INSERT bronze.erp_loc_a101
FROM 'C:\data science\SQL\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
WITH
(
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);
SET @end_time = GETDATE();
PRINT '>> LOADING DURATION:' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + 'seconds'; 



SET @start_time = GETDATE();
PRINT 'Truncating the table: bronze.erp_cust_az12';
TRUNCATE TABLE bronze.erp_cust_az12

PRINT 'Insert the table: bronze.erp_cust_az12'
BULK INSERT bronze.erp_cust_az12
FROM 'C:\data science\SQL\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
WITH
(
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);
SET @end_time = GETDATE();
PRINT '>> LOADING DURATION:' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + 'seconds'; 


SET @start_time = GETDATE();
PRINT 'Truncating the table: bronze.erp_cat_g1v2';
TRUNCATE TABLE bronze.erp_px_cat_g1v2
PRINT 'Insert the table: bronze.erp_px_cat_g1v2'
BULK INSERT bronze.erp_px_cat_g1v2
FROM 'C:\data science\SQL\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
WITH
(
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);
SET @end_time = GETDATE();
PRINT '>> LOADING DURATION:' + CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + 'seconds'; 
SET @batch_end_time = GETDATE();
PRINT '============================================';
PRINT '>> TIME TAKEN TO LOADING THE BRONZE LAYER:'  +  CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)  + 'seconds';
PRINT '============================================';

END TRY
BEGIN CATCH
        PRINT '=================================';
        PRINT 'ERROR LOADING THE BRONZE LAYER';
        PRINT 'Error Message'+ ERROR_MESSAGE();
        PRINT 'Error Message'+ CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error Message'+ CAST(ERROR_STATE() AS NVARCHAR);
        PRINT '=================================';
END CATCH
END
