-- creating tables to load the data 

CREATE TABLE bronze.crm_cust_info(
cst_id INT,
cst_key VARCHAR(20),
cst_firstname VARCHAR(20),
cst_lastname VARCHAR(20),
cst_marital_status VARCHAR(20),
cst_gndr VARCHAR(20),
cst_create_date Date
);

CREATE TABLE bronze.crm_prd_info(
prd_id INT,
prd_key VARCHAR(50),
prd_nm VARCHAR(100),
prd_cost INT,
prd_line VARCHAR(10),
prd_start_dt DATE,
prd_end_dt DATE
);

CREATE TABLE bronze.crm_sales_details(
sls_ord_num VARCHAR(50),
sls_prd_key VARCHAR(50),
sls_cst_id INT,
sls_order_dt INT,
sls_ship_dt INT,
sls_due_dt INT,
sls_sales INT,
sls_quantity INT,
sls_price INT
);

CREATE TABLE bronze.erp_cust_AZ12(
CID VARCHAR(50),
BDATE DATE,
GEN VARCHAR(20)
);

CREATE TABLE bronze.erp_loc_A101(
CID VARCHAR(50),
cntry VARCHAR(50)
);

CREATE TABLE bronze.px_cat_g1v2(
ID VARCHAR(20),
CAT Varchar(30),
SUBcat VARCHAR(30),
maintainance VARCHAR(20)
)

-- Loading the data 
COPY bronze.crm_prd_info
FROM '/Users/krishnabhatia/Downloads/SQL_Database_project/datasets/source_crm/prd_info.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

-- Loading the data 
COPY bronze.crm_cust_info
FROM '/Users/krishnabhatia/Downloads/SQL_Database_project/datasets/source_crm/cust_info.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

-- Loading the data 
COPY bronze.crm_sales_details
FROM '/Users/krishnabhatia/Downloads/SQL_Database_project/datasets/source_crm/sales_details.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');


-- checking the Table got imported correctly or not.
Select count(cst_id) from bronze.crm_cust_info;
