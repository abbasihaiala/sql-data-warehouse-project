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

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS 
BEGIN 
    
    DECLARE @start_time DATETIME , @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
    BEGIN TRY
        SET @batch_start_time = GETDATE();
        PRINT '===================================================================================';
        PRINT 'Loading Bronze Layer Data...';
        PRINT '===================================================================================';
               
        PRINT '--------------------------------------------------------------------------------';
        PRINT 'Loading CRM Tables...';
        PRINT '-----------------------------------------------------------------------------------';
        
        SET @start_time = GETDATE();
        PRINT '>>>> Truncating Table bronze.crm_cust_info...';
        TRUNCATE TABLE bronze.crm_cust_info;
        PRINT '>>>> Loading Data into bronze.crm_cust_info...';
        BULK INSERT bronze.crm_cust_info
        FROM 'F:\LEARNING PROG\SQL\sql-data-warehouse-project-main\01_datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>>>> Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(10)) + ' seconds';
        PRINT '--------------------------------------------------------------------------------';
        
        SET @start_time = GETDATE();
        PRINT '>>>> Truncating Table bronze.crm_prd_info...';
        TRUNCATE TABLE bronze.crm_prd_info;
        PRINT '>>>> Loading Data into bronze.crm_prd_info...';
        BULK INSERT bronze.crm_prd_info
        FROM 'F:\LEARNING PROG\SQL\sql-data-warehouse-project-main\01_datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
            );
        SET @end_time = GETDATE();
        PRINT '>>>> Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(10)) + ' seconds';
        PRINT '--------------------------------------------------------------------------------';
       
        SET @start_time = GETDATE();
        PRINT '>>>> Truncating Table bronze.crm_sales_details...';
        TRUNCATE TABLE bronze.crm_sales_details;
        PRINT '>>>> Loading Data into bronze.crm_sales_details...';
        BULK INSERT bronze.crm_sales_details
        FROM 'F:\LEARNING PROG\SQL\sql-data-warehouse-project-main\01_datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
            );
        SET @end_time = GETDATE();
        PRINT '>>>> Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(10)) + ' seconds';
        
        PRINT '--------------------------------------------------------------------------------';
        PRINT 'Loading ERP Tables...';
        PRINT '-----------------------------------------------------------------------------------';
        
        SET @start_time = GETDATE();
        PRINT '>>>> Truncating Table bronze.erp_loc_a101...';
        TRUNCATE TABLE bronze.erp_loc_a101;
        PRINT '>>>> Loading Data into bronze.erp_loc_a101...';
        BULK INSERT bronze.erp_loc_a101
        FROM 'F:\LEARNING PROG\SQL\sql-data-warehouse-project-main\01_datasets\source_erp\loc_a101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
            );
        SET @end_time = GETDATE();
        PRINT '>>>> Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(10)) + ' seconds';
        PRINT '--------------------------------------------------------------------------------';
       
        SET @start_time = GETDATE();
        PRINT '>>>> Truncating Table bronze.erp_cust_az12...';
        TRUNCATE TABLE bronze.erp_cust_az12;
        PRINT '>>>> Loading Data into bronze.erp_cust_az12...';
        BULK INSERT bronze.erp_cust_az12
        FROM 'F:\LEARNING PROG\SQL\sql-data-warehouse-project-main\01_datasets\source_erp\cust_az12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
            );   
        SET @end_time = GETDATE();
        PRINT '>>>> Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(10)) + ' seconds';
        PRINT '--------------------------------------------------------------------------------';
        
        SET @start_time = GETDATE();
        PRINT '>>>> Truncating Table bronze.erp_px_cat_g1v2...';
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;
        PRINT '>>>> Loading Data into bronze.erp_px_cat_g1v2...';
        BULK INSERT bronze.erp_px_cat_g1v2 
        FROM 'F:\LEARNING PROG\SQL\sql-data-warehouse-project-main\01_datasets\source_erp\px_cat_g1v2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
            );
        SET @end_time = GETDATE();
        PRINT '>>>> Load Duration:' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(10)) + ' seconds';
        SET @batch_end_time = GETDATE();
        PRINT '===================================================================================';
        PRINT 'Bronze Layer Data Load Completed Successfully.';
        PRINT 'Total Load Duration:' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR(10)) + ' seconds';
        PRINT '===================================================================================';
    END TRY
    BEGIN CATCH
        PRINT '===================================================================================';
        PRINT 'Error occurred while loading Bronze Layer Data.';
        PRINT 'Error Message' + ERROR_MESSAGE();
        PRINT 'Error Message'     + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error Line Number' + CAST(ERROR_LINE() AS NVARCHAR);
        PRINT 'Error Severity'    + CAST(ERROR_STATE() AS NVARCHAR);
        PRINT '====================================================================================';
    END CATCH
END
