
--- Load dwh_northwind.sales.dim_customer
insert into dwh_northwind.sales.dim_customer
select 
cast (CustomerID as nvarchar(5)) ,
CompanyName,
COALESCE (ContactName, 'Unknown'),
COALESCE (ContactTitle, 'Unknown'),
COALESCE (Address,'Unknown'),
COALESCE (city,'Unknown'),
COALESCE (Region,'Unknown'),
COALESCE (PostalCode,'Unknown'),
COALESCE (Country,'Unknown'),
COALESCE (Phone,'Unknown'),
COALESCE (Fax,'Unknown')
from [Northwind].[dbo].[Customers] ;
go

--- Load dwh_northwind.sales.dim_supplier
insert into dwh_northwind.sales.dim_supplier
SELECT 
	   [SupplierID]
      ,[CompanyName]
      ,COALESCE ([ContactName],'Unknown')
      ,COALESCE ([ContactTitle],'Unknown')
      ,COALESCE ([Address],'Unknown')
      ,COALESCE ([City],'Unknown')
      ,COALESCE ([Region],'Unknown')
      ,COALESCE ([PostalCode],'Unknown')
      ,COALESCE ([Country],'Unknown')
      ,COALESCE ([Phone],'Unknown')
      ,COALESCE ([Fax],'Unknown')
  FROM [Northwind].[dbo].[Suppliers] 
go

--- Load dwh_northwind.sales.dim_order
insert into dwh_northwind.sales.dim_order
  SELECT 
	   o.[OrderID]
      ,COALESCE (o.[ShipName],'Unknown')
      ,COALESCE (o.[ShipAddress],'Unknown')
      ,COALESCE (o.[ShipCity],'Unknown')
      ,COALESCE (o.[ShipRegion],'Unknown')
      ,COALESCE (o.[ShipPostalCode],'Unknown')
      ,COALESCE (o.[ShipCountry],'Unknown')
	  ,COALESCE (sh.[CompanyName],'Unknown')
	  ,COALESCE (sh.[Phone],'Unknown')
  FROM [Northwind].[dbo].[Orders] o
  LEFT JOIN [Northwind].[dbo].[Shippers] sh
  ON o.ShipVia = sh.ShipperID ;


  --- Load dwh_northwind.sales.dim_employee
		with emp_cte as
			(
				SELECT [EmployeeID]
				, concat (TitleOfCourtesy,' ',FirstName,' ',LastName) as cfullname  
				FROM [Northwind].[dbo].[Employees]
				)
insert into dwh_northwind.sales.dim_employee
  SELECT 
	   e.[EmployeeID]
	  ,concat (COALESCE (e.TitleOfCourtesy,'M') ,' ',e.FirstName,' ',e.LastName) as fullname    
      ,COALESCE (e.[Title],'Unknown')
      ,COALESCE (e.[BirthDate],'Unknown')
      ,COALESCE (e.[HireDate],'Unknown')
      ,COALESCE (e.[Address],'Unknown')
      ,COALESCE (e.[City],'Unknown')
      ,COALESCE (e.[Region],'Unknown')
      ,COALESCE (e.[PostalCode],'Unknown')
      ,COALESCE (e.[Country],'Unknown')
      ,COALESCE (e.[HomePhone],'Unknown')
      ,COALESCE (e.[Extension],'Unknown')
      , COALESCE (emc.cfullname,'1st Management Level')  AS reportTo
      --,cast (t.TerritoryDescription as nvarchar(50) )
	  --,cast (r.RegionDescription as nvarchar(50) )
	   
  FROM [Northwind].[dbo].[Employees] e LEFT JOIN emp_cte emc ON e.ReportsTo = emc.EmployeeID
  --LEFT JOIN [Northwind].[dbo].[EmployeeTerritories] et ON e.EmployeeID = et.EmployeeID
  ---LEFT JOIN [Northwind].[dbo].Territories t ON et.TerritoryID = t.TerritoryID
  ---LEFT JOIN [Northwind].[dbo].Region r ON t.RegionID = r.RegionID ;
go

   --- Load dwh_northwind.sales.dim_product
insert into dwh_northwind.sales.dim_product
   SELECT
	    p.[ProductID]
      , p.[ProductName]
      , COALESCE (p.[QuantityPerUnit],'Unknown')
      , cast (COALESCE (p.[UnitPrice],0) as decimal(19, 2))
      , cast (COALESCE (p.[UnitsInStock],0) as int )
      , cast (COALESCE (p.[UnitsOnOrder],0) as int )
      , cast (COALESCE (p.[ReorderLevel],0) as int )
      , case  
	    when p.[Discontinued] = 1 then 'True'
	    else 'False'
		end 
	  , c.CategoryName
	  , COALESCE (c.Description,'Unknown')
  FROM [Northwind].[dbo].[Products] p 
  LEFT JOIN [Northwind].[dbo].[Categories] c
  ON p.CategoryID = c.CategoryID
go

