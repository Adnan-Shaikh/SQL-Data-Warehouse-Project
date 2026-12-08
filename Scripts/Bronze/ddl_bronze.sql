
/* create database DataWarehouse;

use DataWarehouse;

Create Schema Bronze;
Create Schema Silver;
Create Schema Gold;

*/

use bronze;
 
 /*
 -- For CRM dataset
 
Drop table if exists crm_cust_info;
create table crm_cust_info (
cst_id int,
cst_key	Varchar(20) ,
cst_firstname Varchar (20) ,
cst_lastname Varchar (20),
	cst_marital_status Varchar (20),
	cst_gndr Varchar (10),
	cst_create_date date
);


Drop table if exists prd_info;
create table prd_info (
prd_id int,
prd_key	Varchar(20) ,
prd_nm Varchar (20) ,
prd_cost int ,
prd_line Varchar (10),
prd_start_dt Varchar (10),
prd_end_dt date
);

 
 
alter table crm_prd_info modify prd_start_dt date ;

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
sls_price int
);

 
 
-- For ERP dataset 
Drop table if exists erp_CUST_AZ12;
create table erp_CUST_AZ12 (
	CID varchar(30),
	BDATE date,
	GEN varchar(10)
);

Drop table if exists erp_LOC_A101;
create table erp_LOC_A101 (
	CID varchar(30),
	CNTRY varchar(20)
);

Drop table if exists erp_PX_CAT_G1V2;
create table erp_PX_CAT_G1V2 (
	ID	varchar (10),
    CAT varchar (20),
	SUBCAT varchar (20),
	MAINTENANCE varchar(10)
);
*/

