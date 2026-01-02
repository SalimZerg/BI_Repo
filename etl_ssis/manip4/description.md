**Academic Project in Business Intelligence – Data Flows with SSIS**

Academic Project – Business Intelligence, SSIS, SQL Server



**Project**: Conditional Data Routing and File Integration (Northwind)



**Context:**

Academic project completed as part of my Business Intelligence studies, based on the Northwind database and the integration of CSV files via SSIS data flows.



**Objectives:**



Implement business logic for data separation



Use only SSIS data flows (no SQL tasks)



Apply minimal error handling



Work Performed:



Developed an ETL data flow in SSIS to:



Analyze products in the Northwind Products table



Separate products according to stock levels:



Deficit Products (UnitsInStock ≤ ReorderLevel)



Non-Deficit Products (UnitsInStock > ReorderLevel)



Load results into two separate tables:



DeficitProducts



NonDeficitProducts



Implemented conditional routing using data flow transformations



Applied minimal error handling (redirecting error rows)



Loaded data from two CSV files into a SQL Server table using only SSIS data flows



**Technologies:**



SQL Server Integration Services (SSIS)



SQL Server



Visual Studio



Northwind Database



CSV files



**Results / Achievements:**



Automated separation of products according to business rules



Reliable integration of flat files into SQL Server



Strengthened skills in data flows, ETL, and data quality

