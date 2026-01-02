
---- Load fact table as decimal(3, 2)
insert into [dwh_northwind].[sales].[fact_sales]
select 
       cast (od.[UnitPrice] as decimal(19, 2))
      ,cast (od.[Quantity] as int)
	  ,cast (o.[Freight] as decimal(19, 2))
	  , total_cost = cast (od.[UnitPrice] as decimal(19, 2)) * cast (od.[Quantity] as int)
      ,cast (od.[Discount] as decimal(3, 2))
	  ,total_cost_after_discount = cast ((cast (od.[UnitPrice] as decimal(19, 2)) * cast (od.[Quantity] as int)) * (1 - cast (od.[Discount] as decimal(3, 2))) as decimal(19, 2) )
	  ,do.order_key
	  ,de.employee_key
	  ,ds.supplier_key
	  ,dp.product_key
	  ,dc.customer_key
      ,dd1.date_key ---[OrderDate]
      ,dd2.date_key ---[RequiredDate]
      ,COALESCE (dd3.date_key, -1) ---[ShippedDate]
	  
FROM [Northwind].[dbo].[Orders] o 
LEFT JOIN [Northwind].[dbo].[Order Details] od
ON o.OrderID = od.OrderID
JOIN [dwh_northwind].[sales].[dim_date] dd1
ON o.OrderDate = dd1.[date]
JOIN [dwh_northwind].[sales].[dim_date] dd2
ON o.RequiredDate = dd2.[date]
JOIN [dwh_northwind].[sales].[dim_date] dd3
ON o.ShippedDate = dd3.[date]
JOIN [dwh_northwind].[sales].dim_order do
ON o.OrderID = do.order_id
JOIN [dwh_northwind].[sales].dim_employee de
ON o.EmployeeID = de.employee_id
JOIN [dwh_northwind].[sales].dim_product dp
ON od.ProductID = dp.product_id
JOIN [Northwind].[dbo].Products p
ON od.ProductID = p.ProductID
JOIN [dwh_northwind].[sales].dim_supplier ds
ON p.SupplierID = ds.supplier_id
JOIN [dwh_northwind].[sales].dim_customer dc
ON o.CustomerID = dc.customer_id