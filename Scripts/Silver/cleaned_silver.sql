
-- Data cleaning
-- Check for data quality issues for null or duplicate values in the primary key cst_id

select cst_id, count(*) from crm_cust_info group by cst_id having count(*) > 1; 
/*
this query tells MYSQL to select all the customer ids and display only those where their count appear more than oncce
such that those id's may be duplicated and we can also see 4 null values 
 */
 -- Query to remove duplicates and nulls
select
* from
(
	select *, row_number() over (partition by cst_id order by cst_create_date Desc) as flag_last
	from crm_cust_info where cst_id is not null
)t where flag_last =1 ;

-- Handling leading and trailing spaces 
select cst_firstname from crm_cust_info where cst_firstname != Trim(cst_firstname);
select cst_lastname from crm_cust_info where cst_lastname != Trim(cst_lastname);
select cst_gndr from crm_cust_info where cst_gndr != Trim(cst_gndr);


select
cst_id,
cst_key,
trim(cst_firstname) as cst_firstname,
trim(cst_lastname) as cst_lastname,
cst_marital_status,
cst_gndr,
cst_create_date
 from
(
	select *, row_number() over (partition by cst_id order by cst_create_date Desc) as flag_last
	from crm_cust_info where cst_id is not null
)t where flag_last =1 ;


-- Handling data consistency 

select cst_marital_status from crm_cust_info group by cst_marital_status;
select cst_gndr from crm_cust_info group by cst_gndr;

select
cst_id,
cst_key,
trim(cst_firstname) as cst_firstname,
trim(cst_lastname) as cst_lastname,
case 
	when cst_marital_status = trim(upper('M')) then "Married"
	when cst_marital_status = trim(upper('S')) then  "Single"
	else 'Unkown'
	end,
case
	when cst_marital_status = trim(upper('M')) then "Male"
	when cst_marital_status = trim(upper('F')) then  "Female"
	else 'Unkown'
end,
cst_create_date
 from
(
	select *, row_number() over (partition by cst_id order by cst_create_date Desc) as flag_last
	from crm_cust_info where cst_id is not null
)t where flag_last =1 ;

-- Query to insert data into silver table 
TRUNCATE TABLE silver.crm_cust_info;
insert into silver.crm_cust_info(cst_id, cst_key, cst_firstname, cst_lastname, cst_marital_status, cst_gndr, cst_create_date)
select
cst_id,
cst_key,
trim(cst_firstname) as cst_firstname, -- removing unwanted spaces
trim(cst_lastname) as cst_lastname,
case 
	when cst_marital_status = trim(upper('M')) then "Married" -- Data normalization and standardisation
	when cst_marital_status = trim(upper('S')) then  "Single"
	else 'Unkown'
	end,
case
	when cst_marital_status = trim(upper('M')) then "Male"
	when cst_marital_status = trim(upper('F')) then  "Female"
	else 'Unkown'
end,
case
when cast(cst_create_date as char)  = '0000-00-00' then null else cst_create_date end AS cst_create_date
 from
(
	select *, row_number() over (partition by cst_id order by cst_create_date Desc) as flag_last
	from crm_cust_info WHERE cst_id IS NOT NULL AND cst_id != 0
)t where flag_last =1; -- removing duplicates

select * from crm_cust_info;



-- Clean crm_prd_info
select * from crm_prd_info ;

select count(*),prd_key from crm_prd_info group by prd_key having count(*) > 1;

select * from crm_prd_info where trim(prd_key) != prd_key; 
/* 
no leading or trailing spaces found  although by using the query above it was found that this column has duplicates but by analysing
the rest of data associated with it i got to know that it may be a different order
*/
select count(*) from crm_prd_info where prd_nm != trim(prd_nm); -- 69 leading and trailing spaces found use trim() function


select * from crm_prd_info ;

-- final query that handles data consistency ,standardisation and normalization 
select 
prd_id, 
replace(substring(prd_key,1,5),'-','_') as cat_id,
substring(prd_key,7,length(prd_key)) as prd_key,
trim(prd_nm) as prd_nm,
prd_cost,
case trim(upper(prd_line)) 
	when 'M' then 'Mountain'
	when 'S' then 'Other sales route'
	when 'R' then 'Roads'
	when 't' then 'touring'
	else 'n/a'
end as prd_line,
prd_start_dt,
subdate(lead(prd_start_dt) over (partition by prd_key order by prd_start_dt), interval 1 day) as prd_end_dt
from crm_prd_info;


TRUNCATE TABLE silver.crm_prd_info;
insert into silver.crm_prd_info(prd_id,cat_id,prd_key,prd_nm , prd_cost, prd_line, prd_start_dt,prd_end_dt) 
select 
prd_id, 
replace(substring(prd_key,1,5),'-','_') as cat_id,
substring(prd_key,7,length(prd_key)) as prd_key,
trim(prd_nm) as prd_nm,
prd_cost,
case trim(upper(prd_line)) 
	when 'M' then 'Mountain'
	when 'S' then 'Other sales route'
	when 'R' then 'Roads'
	when 't' then 'touring'
	else 'n/a'
end as prd_line,
prd_start_dt,
subdate(lead(prd_start_dt) over (partition by prd_key order by prd_start_dt), interval 1 day) as prd_end_dt
from crm_prd_info;

select * from crm_prd_info;

-- Load data into silver.crm_sales_details
truncate table silver.crm_sales_details;

insert into silver.crm_sales_details (sls_ord_num, sls_prd_key, sls_cust_id, sls_order_dt, sls_ship_dt, sls_due_dt,sls_sales,sls_quantity,sls_price)
select distinct
sls_ord_num,
sls_prd_key,
sls_cust_id,
nullif(sls_order_dt,0000-00-00),
sls_ship_dt,
sls_due_dt,
case when sls_sales is null or sls_sales <=0 or sls_sales != sls_quantity * abs(sls_price) 
	then sls_quantity * abs(sls_price )
	 else sls_sales 
end as sls_sales,
sls_quantity,
case when sls_price is null or sls_price <= 0
	then sls_sales / nullif(abs(sls_quantity),0)
else sls_price
end as sls_price
from bronze.crm_sales_details;
    
select * from crm_sales_details;


-- clean and load erp_cust_az12

select * from erp_cust_az12;

insert into silver.erp_cust_az12(cid,BDATE,gen)
select substring(CID,4,length(CID)) as CID,
case when erp_cust_az12.BDATE > now() then null
	 else erp_cust_az12.BDATE
end as BDATE,
case when upper(trim(GEN)) in ('F','FEMALE') then 'Female'
	 when upper(trim(GEN)) in ('M','MALE') then 'Male'
     else 'n/a'
     end as GEN
from erp_cust_az12
;

select * from erp_cust_az12 where gen not in ('Male','Female'); -- Data Quality Check

-- clean and load erp_loc_a101
select distinct cntry from erp_loc_a101;

insert into silver.erp_loc_a101 (cid,cntry)
select replace(cid,'-','') as CID,
case When upper(trim(cntry)) in ('US','USA') then 'United States'
	when upper(trim(cntry)) in ('DE','GERMANY') then 'Germany'
    when trim(cntry) = '' or cntry is null then 'n/a'
    else cntry
end as cntry
from bronze.erp_loc_a101
;
select * from silver.erp_loc_a101;


-- Clean and load erp_px_cat_g1v2

select * from erp_px_cat_g1v2 where trim(cat) != cat; -- no leading or trailing spaces all 3 columns
select distinct cat from erp_px_cat_g1v2; -- consistent data
select distinct subcat from erp_px_cat_g1v2 where trim(subcat) != subcat; -- consistent data
select distinct maintenance from erp_px_cat_g1v2;

-- the data can be loaded in the silver layer as this table passes all the quality checks and needs no transformation

insert into silver.erp_px_cat_g1v2 (id,cat,subcat,MAINTENANCE)
select * from bronze.erp_px_cat_g1v2;

select * from silver.erp_px_cat_g1v2;
