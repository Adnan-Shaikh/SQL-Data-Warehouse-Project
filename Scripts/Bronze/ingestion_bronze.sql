SET GLOBAL local_infile = 1;

-- Full load [Truncate +insert ]

Truncate table crm_cust_info;
load data local infile 'D:\\Data analytics\\MySQL\\sql-data-warehouse-project-main\\sql-data-warehouse-project-main\\01_datasets\\source_crm\\cust_info.csv'
into table crm_cust_info
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows
;

-- Select count(*) from crm_cust_info;

Truncate table crm_prd_info;
load data local infile "D:\\Data analytics\\MySQL\\sql-data-warehouse-project-main\\sql-data-warehouse-project-main\\01_datasets\\source_crm\\prd_info.csv"
into table crm_prd_info
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows;

-- select count(*) from crm_prd_info;

truncate table crm_sales_details;
load data local infile "D:\\Data analytics\\MySQL\\sql-data-warehouse-project-main\\sql-data-warehouse-project-main\\01_datasets\\source_crm\\sales_details.csv"
into table crm_sales_details
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows;

-- ERP datasets
truncate table erp_cust_az12;
load data local infile "D:\\Data analytics\\MySQL\\sql-data-warehouse-project-main\\sql-data-warehouse-project-main\\01_datasets\\source_erp\\CUST_AZ12.csv"
into table erp_cust_az12
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows;

truncate table erp_loc_a101;
load data local infile "D:\\Data analytics\\MySQL\\sql-data-warehouse-project-main\\sql-data-warehouse-project-main\\01_datasets\\source_erp\\LOC_A101.csv"
into table erp_loc_a101
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows;

truncate table erp_px_cat_g1v2;
load data local infile "D:\\Data analytics\\MySQL\\sql-data-warehouse-project-main\\sql-data-warehouse-project-main\\01_datasets\\source_erp\\PX_CAT_G1V2.csv"
into table erp_px_cat_g1v2
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows;

