/*===================================
  DDL Srcipt: Create Bronze Tables
  ===================================
  
  Script purpose:
    This script create table in the 'bronze' database
    Run this scipt to re-define the DDL structure of "bronze " tables 
    ==================================================================
*/

/* create table customer information */

create table bronze.crm_cust_info(
cst_id INT,
cst_key varchar(50),
cst_firstname varchar(50),
cst_lastname varchar(50),
cst_material_status varchar(50),
cst_gndr varchar(50),
cst_create_date DATE
);

/* create table product information */

create table bronze.crm_prd_info(
prd_id INT,
prd_key varchar(50),
prd_nm varchar(50),
prd_cost INT,
prd_line varchar(50),
prd_start_dt DATE,
prd_end_dt Date
);


/* create table sales details  */

create table bronze.crm_sales_details(
sls_ord_num INT,
sls_prd_key varchar(50),
sls_cust_id INT,
sls_sales INT,
sls_price INT,
sls_quantity INT,
sls_order_dt DATE,
sls_ship_dt Date,
sls_due_dt DATE
);

/* create source  erp  */

create table bronze.erp_CUST_AZ12(
CID varchar(50),
BDATE DATE,
GEN VARCHAR(50)
);

create table bronze.erp_LOC_A101(
CID varchar(50),
CNTRY VARCHAR(50)
);

create table bronze.erp_PX_CAT_G1V2(
ID varchar(50),
CAT VARCHAR(50),
SUBCAT VARCHAR(50),
MAINTENANCE VARCHAR(50)
);


    
