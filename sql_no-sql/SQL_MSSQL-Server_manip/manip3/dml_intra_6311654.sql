use Northwind
go

----- ajouter 1 fournisseur dans la table de fournisseurs
insert into Suppliers 
(CompanyName,ContactName,ContactTitle,Address,City, Region,PostalCode,Country,Phone,Fax,HomePage) 
values 
('ExamInfra','Jhon Jhony','CEO','9 Rue Rivard','Montreal','Quebec','H1G 0S1','Canada','(1)5443544444','(1)544666666','www.test.com') ;


----- ajouter un produit  pour  le fournisseur créé
insert into Products  
(ProductName,SupplierID,CategoryID,QuantityPerUnit,UnitPrice, UnitsInStock,UnitsOnOrder,ReorderLevel,Discontinued) 
values 
('Smoked fish',30,8,'10 Kg pkg ',50.00,40,10,15,0) ;


--- mettre à jour les tables nécessaires pour un client  qui ne fait plus affaire avec la compagnie
delete from Customers 
where CustomerID IN (
	select CustomerID 
	from Customers  
	where CustomerID NOT IN (select CustomerID from Orders)) ;


--- mettre à jour les tables nécessaires pour un employé qui déménage.  
delete from EmployeeTerritories where EmployeeID = 1 and TerritoryID = 06897 ;

delete from EmployeeTerritories 
where EmployeeID = 2 and TerritoryID IN (01581,01730,01833,02116,02139,02184) ;

delete from EmployeeTerritories 
where EmployeeID = 3 and TerritoryID IN (30346,31406,32859) ;

delete from EmployeeTerritories 
where EmployeeID = 4 and TerritoryID IN (20852,27403) ;

delete from EmployeeTerritories 
where EmployeeID = 5 and TerritoryID IN (02903,07960,08837,10019,10038,11747) ;

delete from EmployeeTerritories 
where EmployeeID = 6 and TerritoryID IN (85014,85251,98004,98052) ;

delete from EmployeeTerritories 
where EmployeeID = 7 and TerritoryID IN (60179,60601,80202,80909,90405,94025,94105,95008,95054);
