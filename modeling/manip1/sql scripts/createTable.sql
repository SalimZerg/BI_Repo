USE dwh_northwind
Go

CREATE SCHEMA sales; --- create schema sales for sales data mart
Go

-- create sales.dim_date:
DROP TABLE if exists sales.dim_date
Go

CREATE TABLE sales.dim_date (
  [date_key] int NOT NULL constraint dim_date_dateKey_pk primary key identity
, [date] date NOT NULL  -- valeur de type datetime stockée dans la table
, [date_name] nVarchar(50)  -- nom du jour
, [month] int NOT NULL -- numéro de mois de l'année
, [month_name] nVarchar(50) NOT NULL -- nom du mois de l'année
, [quarter] int NOT NULL --le numéro du trimestre (1,2,3 ou 4)
, [quarter_name] nVarchar(50) NOT NULL -- un nom de trimestre obtenu en concaténant plusieurs info
, [year] int NOT NULL -- l'année numérique
, [year_name] nVarchar(50) NOT NULL  -- info sur l'année (en chaine de caractères)
)
Go



-- create sales.dim_product:
DROP TABLE if exists sales.dim_product
GO

CREATE TABLE sales.dim_product (
  product_key int NOT NULL constraint dim_product_productKey_pk primary key identity
, product_id	int	not null
, product_name	nvarchar(40)	not null
, quantity_per_unit	nvarchar(20)	not null
, product_unit_price	money	not null
, units_in_stock	int	not null
, unit_on_order	int	not null
, reorder_level	int	not null
, discontinued	nvarchar(10)	not null
, category_name	nvarchar(15)	not null
, description	nvarchar(MAX)	not null

)
Go


-- create sales.dim_supplier:
DROP TABLE if exists sales.dim_supplier
GO

CREATE TABLE sales.dim_supplier (
  supplier_key int NOT NULL constraint dim_supplier_supplierKey_pk primary key identity
, supplier_id                 int           not null
, supp_company_name           nvarchar(40)  not null
, supp_contact_name           nvarchar(30)  not null
, supp_contact_title          nvarchar(30)  not null
, supp_address                nvarchar(60)  not null
, supp_city                   nvarchar(15)  not null
, supp_region                 nvarchar(15)  not null
, supp_postal_code            nvarchar(10)  not null
, supp_country                nvarchar(15)  not null
, supp_phone                  nvarchar(24)  not null
, supp_fax                    nvarchar(24)  not null

)
Go


-- create sales.dim_employee:
DROP TABLE if exists sales.dim_employee
GO

CREATE TABLE sales.dim_employee (
  employee_key int NOT NULL constraint dim_employee_employeeKey_pk primary key identity
, employee_id		 int NOT NULL 
, emp_fullname       nvarchar(36)    not null 
, title              nvarchar(30)    not null
, birth_date         datetime        not null
, hire_date          datetime        not null
, emp_address        nvarchar(60)    not null
, emp_city           nvarchar(15)    not null
, emp_region_code    nvarchar(15)    not null
, emp_postal_code    nvarchar(10)    not null
, emp_country        nvarchar(15)    not null
, emp_home_phone     nvarchar(24)    not null
, emp_extension      nvarchar(4)     not null
, emp_manager        nvarchar(36)    not null
---, emp_territory      nvarchar(50)    not null
---, emp_region         nvarchar(50)    not null

)
Go




-- create sales.dim_order:
DROP TABLE if exists sales.dim_order
GO

CREATE TABLE sales.dim_order (
  order_key int NOT NULL constraint dim_order_orderKey_pk primary key identity
, order_id				int          not null	
, ship_name             nvarchar(40) not null
, ship_address          nvarchar(60) not null
, ship_city             nvarchar(15) not null
, ship_region           nvarchar(15) not null
, ship_postal_code      nvarchar(10) not null
, ship_country          nvarchar(15) not null
, shipping_company      nvarchar(40) not null
, shipping_phone        nvarchar(24) not null

)
Go



-- create sales.dim_customer:
DROP TABLE if exists sales.dim_customer
GO

CREATE TABLE sales.dim_customer (
  customer_key int NOT NULL constraint dim_customer_customerKey_pk primary key identity
, customer_id			nvarchar(5)  not null 
, cust_company_name     nvarchar(40) not null
, cust_contact_name     nvarchar(30) not null
, cust_contact_title    nvarchar(30) not null
, cust_address          nvarchar(60) not null
, cust_city             nvarchar(15) not null
, cust_region           nvarchar(15) not null
, cust_postal_code      nvarchar(10) not null
, cust_country          nvarchar(15) not null
, cust_phone            nvarchar(24) not null
, cust_fax              nvarchar(24) not null

)
Go

-- create fact table sales.fact_sales
DROP TABLE if exists sales.fact_sales
GO

CREATE TABLE sales.fact_sales (
  order_unit_price                decimal(19, 2) not null  
, quantity                        int            not null  
, delivery_cost                   decimal(19, 2) not null  
, total_cost                      decimal(19, 2) not null  
, discount                        decimal(19, 2) not null  
, total_cost_after_discount       decimal(19, 2) not null  
, order_key                       int           not null   
, employee_key                    int           not null   
, supplier_key                    int           not null   
, product_key                     int           not null   
, customer_key                    int           not null   
, order_date_key                  int           not null   
, required_date_key               int           not null   
, shipped_date_key                int           not null   
  
)
Go
 
--- Add contraint 
Alter Table sales.fact_sales With Check Add Constraint factSales_orderKey_dimOrder
Foreign Key   (order_key) References sales.dim_order(order_key) ;

Alter Table sales.fact_sales With Check Add Constraint factSales_employeeKey_dimEmployee
Foreign Key (employee_key) References sales.dim_employee(employee_key) ;

Alter Table sales.fact_sales With Check Add Constraint factSales_supplierKey_dimSupplier
Foreign Key (supplier_key) References sales.dim_supplier(supplier_key) ;

Alter Table sales.fact_sales With Check Add Constraint factSales_productKey_dimProduct
Foreign Key (product_key) References sales.dim_product(product_key) ;


Alter Table sales.fact_sales With Check Add Constraint factSales_customerKey_dimCustomer
Foreign Key (customer_key) References sales.dim_customer(customer_key) ;


Alter Table sales.fact_sales With Check Add Constraint factSales_orderDateKey_dimDate
Foreign Key (order_date_key) References sales.dim_date(date_key) ;

Alter Table sales.fact_sales With Check Add Constraint factSales_requiredDateKey_dimDate
Foreign Key (required_date_key) References sales.dim_date(date_key) ;

Alter Table sales.fact_sales With Check Add Constraint factSales_shippedDateKey_dimDate
Foreign Key (shipped_date_key) References sales.dim_date(date_key) ;

Alter Table sales.fact_sales With Check Add Constraint factSales_comps_pk
PRIMARY KEY CLUSTERED ( order_key ,employee_key ,supplier_key , product_key, customer_key ) ;


---- Backup the DB 
DECLARE @BackupFile NVARCHAR(260)

SET @BackupFile = N'C:\SSIS_manip\TP2\bk\dwh_northwind_'+ FORMAT(getDate(), 'yyyyMMddHmmss') + N'.bak'

BACKUP DATABASE dwh_northwind 
TO DISK = @BackupFile
GO
