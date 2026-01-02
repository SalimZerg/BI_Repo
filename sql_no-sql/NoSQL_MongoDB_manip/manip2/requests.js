 
 
 
// The current database to use.
use("test");
 
1//Afficher documents dans la collection //
 
db.TP2.find();
 
2//Afficher le nombre de documents dans la collection
 
db.TP2.count();
 
3//Afficher les documents dans l'équipe est Hamilton Tigers,Edmonton Eskimos
// normalement le resultat doit contenir seuelement Hamilton Tigers,Edmonton Eskimos
 
db.TP2.find({
  "values.team": { $in: ["Hamilton Tigers", "Edmonton Eskimos"] }
});
 
 
4// Affichage tous a part Values (Annee , Team et le sport)
db.TP2.find({}, {"values" : 0 });
 
5// Affichage la ville (Keys) et la population
 
db.TP2.find({}, {"key":1 , "population" : 1 });
 
 
6// Afficher les trois villes le plus peuplées
 
db.TP2.find({}, {"key":1 , "population" : 1 }).sort ({"population":-1}).limit(3);
 
 
7// Afficher les trois villes le plus peuplées et exclure l'id
 
db.TP2.find({}, {"key":1 , "population" : 1 ,"_id" : 0 }).sort ({"population":-1}).limit(3);
 
 
 
8//  Affichage population entre 15000 et 30000 habitants (inclus) trié par ordre décroissant de la population
 
db.TP2.find ({"population" : {$lte: 30000 , $gte: 15000}}, {"key":1 , "population" : 1 ,"_id" : 0 }
                  ).sort({"population":-1});
 
 
9 // Inserer un document
 
db.TP2.insertOne ({
 
 
    "key": "Bois de Boulogne, WI",
    "values": [
        {
            "year": 2025,
            "team": "Green ",
            "sport": "nfl"
        }
    ],
    "population": 320050,
    "seasons": {
        "soccer_w": 19,
        "volleyball_w": 21
    }
}
);
 
 
//10 - Update document : poplulation à 3000 pour le Key "Bois de Boulogne, WI"
 
db.TP2.updateMany(
 
  { key : "Bois de Boulogne, WI" } ,
  { $set : {population : 3000}}
 
)
 
11// Supprimer le document "key: "Green Bay, WI" "
 
db.TP2.deleteOne(
 
  {"key": "Green Bay, WI"}
  }}
])
 
 
12//Aggregate Sum de saisons CFL gangnées par ville
 
db.TP2.aggregate([
  {
    $group: { _id : "$key" , total : { $sum: "$seasons.cfl" }}
 
  }
  ])
 
 
  13 // LOOKUP -- Jointure entre les deux collections pour afficher un seul document les details de localisation
 
 
  db.TP2.aggregate([
    {
      $lookup: {
        from: "LOCALISATION",      
        localField: "key",
        foreignField: "ville",    
        as: "LOCALISATION_info"      
    }
  ])
 