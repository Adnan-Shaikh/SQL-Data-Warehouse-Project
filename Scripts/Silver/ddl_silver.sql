
-- Silver layer ddl here we add the metadata columns in each tables and the structure is almost same as bronze layer we just copy and paste the schema of other tables add the metadata here.
use silver;



Drop table if exists crm_cust_info;
create table crm_cust_info (
cst_id int,
cst_key	Varchar(20) ,
cst_firstname Varchar (20) ,
cst_lastname Varchar (20),
	cst_marital_status Varchar (20),
	cst_gndr Varchar (10),
	cst_create_date date,
    dwh_create_date Datetime default now() -- metadata column for silver layer
);


Drop table if exists prd_info;
create table prd_info (
prd_id int,
prd_key	Varchar(20) ,
prd_nm Varchar (20) ,
prd_cost int ,
prd_line Varchar (10),
prd_start_dt date,
prd_end_dt date,
    dwh_create_date Datetime default now()  -- metadata column for silver layer
);

rename table prd_info to crm_prd_info;
 
Drop table if exists crm_sales_details;
create table crm_sales_details (
sls_ord_num Varchar (20),
sls_prd_key	Varchar(20) ,
sls_cust_id int ,
sls_order_dt date ,
sls_ship_dt date ,
sls_due_dt date ,
sls_sales int,
sls_quantity int,
sls_price int,
    dwh_create_date Datetime default now()  -- metadata column for silver layer
);

 
 
-- For ERP dataset 
Drop table if exists erp_CUST_AZ12;
create table erp_CUST_AZ12 (
	CID varchar(30),
	BDATE date,
	GEN varchar(10),
    dwh_create_date Datetime default now()  -- metadata column for silver layer
);

Drop table if exists erp_LOC_A101;
create table erp_LOC_A101 (
	CID varchar(30),
	CNTRY varchar(10),
    dwh_create_date Datetime default now()  -- metadata column for silver layer
);

Drop table if exists erp_PX_CAT_G1V2;
create table erp_PX_CAT_G1V2 (
	ID	varchar (10),
    CAT varchar (20),
	SUBCAT varchar (20),
	MAINTENANCE varchar(10),
    dwh_create_date Datetime default now()  -- metadata column for silver layer
);
