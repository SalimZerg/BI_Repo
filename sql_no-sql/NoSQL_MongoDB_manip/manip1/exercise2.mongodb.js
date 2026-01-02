

// Select the database to use.
use('test');

// Vérifiez le nombre de documents dans la collection créée 
db.airbnb.count() ;


// Les logements qui ont plus d’une chambre à coucher
db.airbnb.find ({"bedrooms" : {$gt: 1}}) ;

// Les logements qui coutent entre 200 et 400 $
db.airbnb.find({ "price": { $lte: NumberDecimal("400") , $gte: NumberDecimal("200")}})  

//Les logements de type appartement. Afficher uniquement le nom, le nombre de chambres et de lits
db.airbnb.find ({"property_type" : "Apartment" }, {"name":1 , "bedrooms" : 1 ,"beds" : 1 ,"_id" : 0 });


//Les appartements  dont les hôtes sont des superhosts.
db.airbnb.find ({"host.host_is_superhost" : true } );
