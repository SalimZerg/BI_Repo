use test
go

---1 Calculer le min max des prix de produits, et la somme de profits par commande
select min(product_price)prixProduiMin, max(product_price) as prixProduiMax, sum(profit_per_order) as sumDeProfit from incom2024_delay_example_dataset ;

----2 Calculer la moyenne de profit par commande, par ville de clients
select avg(profit_per_order) as avgProfit, customer_city
from incom2024_delay_example_dataset
group by customer_city
order by avg(profit_per_order) ;

---3 compter le nombre de payment par type 
select count(payment_type) as Nbr , payment_type from incom2024_delay_example_dataset 
group by  payment_type ;

----4 Afficher le nombre de ventes par produit vendue 10 fois et plus 
select count(product_name) as countProduit , product_name
from incom2024_delay_example_dataset
group by product_name
having count(product_name) >= 10 ;


---5 Afficher les commandes par pays  qui sont faites entre 2015 et 2017
select product_name, order_date, order_country, order_status
from incom2024_delay_example_dataset
where order_date > '20151231' and  order_date <= '20171231'	;

---6 Sélectionner tous les produits vendus dans une catégorie spécifique (categorie 17)
SELECT product_name, product_price, sales, category_name, category_id 

FROM incom2024_delay_example_dataset 

WHERE category_id = 17;
 

--7 Calculer la moyenne du profit par commande pour chaque type de paiement
SELECT payment_type, AVG(profit_per_order) AS avg_profit_per_order 

FROM incom2024_delay_example_dataset 

GROUP BY payment_type;
 
--8 Calculer le max de discount par pays et afficher en order decroissant 
SELECT MAX(order_item_discount) as MAX_DISCOUNT , order_country

FROM incom2024_delay_example_dataset 

group by order_country 

order by MAX_DISCOUNT desc;
 
 
---9 Afficher les clients qui ne sont pas dans aucune ville de commandes

select count (customer_id) from incom2024_delay_example_dataset 
where customer_city NOT IN (select order_city from incom2024_delay_example_dataset)	 ;
 
---10 Mis a jour de tout les commande qui ont un status pending en closed 
update incom2024_delay_example_dataset set order_status = 'CLOSED' where order_status = 'PENDING' ;

---11 Afficher les clients qui habitent dans la meme ville que la ville de la commande (avec Self Join)
select t1.customer_id, t1.customer_city, t2.order_city 
from incom2024_delay_example_dataset t1  JOIN incom2024_delay_example_dataset t2 
ON (t1.customer_id =  t2.customer_id  AND t1.customer_city = t2.order_city);


---12 Afficher les villes de clients peut import ils habitent dans les memes villes de commandes ou pas 
select t1.customer_id, t1.customer_city, t2.order_city 
from incom2024_delay_example_dataset t1 LEFT JOIN incom2024_delay_example_dataset t2 
ON (t1.customer_id =  t2.customer_id  AND t1.customer_city = t2.order_city);


---13 Afficher les villes des commandes peut import que les clients habitent dans les memes villes ou pas 
select t1.customer_city,t2.customer_id, t2.order_city 
from incom2024_delay_example_dataset t1 RIGHT JOIN incom2024_delay_example_dataset t2 
ON (t1.customer_id =  t2.customer_id  AND t1.customer_city = t2.order_city)
order by t1.customer_city ;

