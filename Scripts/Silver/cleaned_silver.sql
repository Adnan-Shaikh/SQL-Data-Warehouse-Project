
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
