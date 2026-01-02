------ Create intra6311654 database
USE [master]
GO
  -- step 1) DROP the intra6311654 DB if already exist
IF  EXISTS (SELECT name FROM sys.databases WHERE name = 'intra6311654')
  BEGIN
    DROP DATABASE [intra6311654]
  END
GO
   --step 2) CREATE intra6311654 DB 
CREATE DATABASE intra6311654
GO

Use intra6311654
Go

--- Create the staging table
DROP TABLE if exists SubscripionStaging ;

CREATE TABLE SubscripionStaging (
[code cours] varchar(10) ,
[nom cours] varchar(20) ,
[duree] varchar(8) ,
[code campus] varchar(5) ,
[emplacement] varchar(20) ,
[date] varchar(8) ,
[nombreInscription] varchar(6) 
);


--- Create dimension tables
CREATE TABLE DimDates (
  [DateKey] int NOT NULL PRIMARY KEY IDENTITY
, [Date] date NOT NULL  -- valeur de type datetime stockée dans la table
, [DateName] nVarchar(50)  -- nom du jour
, [Month] int NOT NULL -- numéro de mois de l'année
, [MonthName] nVarchar(50) NOT NULL -- nom du mois de l'année
, [Quarter] int NOT NULL --le numéro du trimestre (1,2,3 ou 4)
, [Session] nVarchar(50) NOT NULL -- Automne, Hiver, Été
, [Year] int NOT NULL -- l'année numérique
, [YearName] nVarchar(50) NOT NULL  -- info sur l'année (en chaine de caractères)
)
Go



CREATE TABLE DimCampus (
  [codeCampus] varchar(5) NOT NULL  , 
  [emplacement] varchar(20) NOT NULL  
)
Go

CREATE TABLE DimCours (
  [codeCours] varchar(10) NOT NULL  , 
  [nomCours] varchar(20) NOT NULL  
)
Go
 
--- Create Fact table
CREATE TABLE FactInscription (
  [codeCours] varchar(10) NOT NULL , 
  [codeCampus] varchar(5) NOT NULL ,
  [DateKey] int NOT NULL ,
  [duree] int NOT NULL ,
  [nombreInscription] int NOT NULL DEFAULT 0 
)
Go

--- Create Constraint
Alter Table DimCampus Add Constraint
	PK_DimCampus primary key ( [codeCampus] ) 	
Go	

Alter Table DimCours Add Constraint
	PK_DimCours primary key ( [codeCours] ) 	
Go	

Alter Table FactInscription Add Constraint
	PK_FactInscription primary key ( [codeCampus], [codeCours] ) 		
Go

Alter Table FactInscription Add Constraint
	FK_FactInscription_DimCampus Foreign Key( [codeCampus] ) 
	References DimCampus ( [codeCampus] ) 
Go

Alter Table FactInscription Add Constraint
	FK_FactInscription_DimCours Foreign Key( [codeCours] ) 
	References DimCours ( [codeCours] ) 
Go

Alter Table FactInscription Add Constraint
	FK_FactInscription_DimDates Foreign Key( [DateKey] ) 
	References DimDates ( [DateKey] ) 
Go