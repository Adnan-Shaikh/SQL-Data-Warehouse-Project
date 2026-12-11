select cst_key , count(*) from (select 
	ci.cst_id,
	ci.cst_key,
    ci.cst_firstname,
    ci.cst_lastname,
    ci.cst_marital_status,
    ci.cst_gndr,
    ci.cst_create_date,
    ca.BDATE,
    ca.GEN,
    la.CNTRY   
from silver.crm_cust_info ci 
	left join silver.erp_cust_az12 ca
on ci.cst_key = ca.CID
	left join silver.erp_loc_a101 la
on ci.cst_key = la.CID
)count_of_primary_key group by cst_key having count(*) > 1;  -- This outer query verifies that we do not have any duplicates after jopining records

-- if you observed there are 2 columns of gender go on and explore it the final query states using the crm source for the gender value as per the source system experts and if it has issues use the erp source
select distinct
	ci.cst_gndr as crm_gen,
    ca.gen as erp_gen,
    case when cst_gndr != 'n/a' then ci.cst_gndr
     else coalesce(ca.gen,'n/a')
     end as gender
from silver.crm_cust_info ci 
	left join silver.erp_cust_az12 ca
on ci.cst_key = ca.CID
	left join silver.erp_loc_a101 la
on ci.cst_key = la.CID 
order by 1,2;

-- Final query 
create view dim_customers as
select 
	row_number() over (order by cst_id) as Customer_key,
	ci.cst_id as Customer_id,
	ci.cst_key as Customer_Number,
    ci.cst_firstname as First_name,
    ci.cst_lastname as Last_name,
    case when cst_gndr != 'n/a' then ci.cst_gndr
     else coalesce(ca.gen,'n/a')
     end as gender,
    ci.cst_marital_status as Marital_status,
    ca.BDATE as Customer_Birthdate,
    la.CNTRY  as Customer_country ,
    ci.cst_create_date as Customer_create_date
from silver.crm_cust_info ci 
	left join silver.erp_cust_az12 ca
on ci.cst_key = ca.CID
	left join silver.erp_loc_a101 la
on ci.cst_key = la.CID ;

select distinct gender from dim_customers; -- Data Correctness check




