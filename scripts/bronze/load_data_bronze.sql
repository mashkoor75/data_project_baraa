    set @start_time = now(3);
    -- CRM customer information---
    TRUNCATE TABLE bronze.crm_cust_info;
    load data local infile 'E:/SQL/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
    into table bronze.crm_cust_info
    fields terminated by ','
    ignore 1 ROWS;

-- CRM product information---
    TRUNCATE TABLE bronze.crm_prd_info ;
    load data local infile 'E:/SQL/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/prd_info.csv'
    into table bronze.crm_prd_info
    fields terminated by ','
    ignore 1 ROWS;

-- CRM sales information---
    TRUNCATE TABLE bronze.crm_sales_details ;
    load data local infile 'E:/SQL/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/sales_details.csv'
    into table bronze.crm_sales_details
    fields terminated by ','
    ignore 1 ROWS;

-- ERP customer information---
    TRUNCATE TABLE bronze.erp_cust_az12 ;
    load data local infile 'E:/SQL/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/cust_az12.csv'
    into table bronze.erp_cust_az12
    fields terminated by ','
    ignore 1 ROWS;

-- ERP location information---
    TRUNCATE TABLE bronze.erp_loc_a101 ;
    load data local infile 'E:/SQL/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/loc_a101.csv'
    into table bronze.erp_loc_a101
    fields terminated by ','
    ignore 1 ROWS;
    
-- ERP product category information---

    TRUNCATE TABLE bronze.erp_px_cat_g1v2 ;
    load data local infile 'E:/SQL/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/px_cat_g1v2.csv'
    into table bronze.erp_px_cat_g1v2
    fields terminated by ','
    ignore 1 ROWS;
    
SET @end_time = now(3);
-- execution time 
select
    @start_time as start_time, 
    @end_time as end_time,
    timestampdiff(second, @start_time, @end_time )
    as total_duration_seconds;
 
 




