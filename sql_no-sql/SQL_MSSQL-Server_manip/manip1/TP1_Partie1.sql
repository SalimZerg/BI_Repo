use Northwind
go

--- Afficher les noms de companies et leurs villes qui sont en France
select companyName,city from customers where country = 'france';

----- Afficher le nombre de commandes par pays et trier par pays par ordre alphabetique 
select shipCountry, count(*) as 'Nombre de commande' 
from orders 
group by ShipCountry  
order by shipCountry ;

----- Afficher les employees qui travaillent en USA
select * from employees where country = 'USA';



------- Faire la mise a jour des region (nouvelle valeut WESTERN) des emplyees qui sont a la ville de London et confirmer la transaction
Begin transaction 
UPDATE employees
		SET region='WESTERN'
		WHERE city='london';
commit;


--- Rajouter un nouveau employee 
insert into employees 
(Firstname, Lastname, BirthDate,Address, City, region, country,
homephone, title,titleofcourtesy, Photo,Notes,PhotoPath,reportsTo,Extension,hireDate,postalcode)
values 
('Fafa','Fifi','20000101','15 Old Street', 'Liverpool', 'WEST','UK',
'554331111','Supervisor','Mr.','','MBA','',2,455,'20200101','765542');


--- Supprimer un employee avec ID 12 et 14
delete from employees where employeeID=12 or employeeID=14 ;


--- Afficher les details des employees qui ont fait l'entree de commande (details produit+ details 
---fournissuer) jusqu'a la livraison (details client final + details transporteur)

select e.EmployeeID, e.lastname employeeLastName, e.firstName employeeFirstName,e.title employeePosition, 
o.orderid, o.orderdate, od.ProductID,od.UnitPrice,od.Quantity,
p.ProductName , s.CompanyName nomFournissuer , s.Country payFournisseur, sh.CompanyName nomCompanyTransport,c.ContactName contactClient,c.Country countryClient
from employees e, orders o, [Order Details] od, Products p, Suppliers s,
Shippers sh, Customers c
where e.EmployeeID = o.EmployeeID and o.OrderID = od.OrderID
and od.ProductID = p.ProductID and p.SupplierID = s.SupplierID
and o.ShipVia = sh.ShipperID and o.CustomerID = c.CustomerID ;

