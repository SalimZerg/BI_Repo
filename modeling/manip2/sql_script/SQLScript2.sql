Use intra6311654
Go

--- Quels cours génèrent le plus d’inscriptions (les 3 premiers)
select TOP (3) b.nomCours, sum (a.nombreInscription) as CoursInscription
from DimCours b , FactInscription a
where b.codeCours = a.codeCours
group by b.nomCours 
order by CoursInscription desc ;

--- Quels campus ont le moins d’inscriptions (les 3 premiers)
select TOP (3) b.codeCampus , sum (a.nombreInscription) as CampusInscription
from DimCampus b , FactInscription a
where b.codeCampus = a.codeCampus
group by b.codeCampus 
order by CampusInscription asc ;

--- Comment évoluent les inscriptions d’une année à l’autre?
select b.Year , sum (a.nombreInscription) as InscriptionParAnnee
from DimDates b , FactInscription a
where b.DateKey = a.DateKey
group by b.Year 
order by b.Year  desc ;