

// Select the database to use.
use('test');


// Creer une collection applee consultants et lui rajouter 3 documents dans la collection consultant.
db.consultants.insertMany([
  {
    "_id": 1,
    "consultantnbr": 6584454,
    "hiredate": "05-12-2014",
    "status": "permanent",
    "project": [{
      "code": "be98bg",
      "dduration": 120 ,
      "clientname": "Bell"
               },
           {
      "code": "ro1223",
      "dduration": 90 ,
      "clientname": "Rogers"
               },
           {
      "code": "vi541hg",
      "dduration": 65 ,
      "clientname": "Videotron"
               }],
    "competencies": ["sql","nosql","python","java","linux","aws"]
  },
  {
    "_id": 2,
    "consultantnbr": 6984412,
    "hiredate": "12-01-2017",
    "status": "contractuel",
    "project": [{
      "code": "te98bg",
      "dduration": 89 ,
      "clientname": "Telus"
               },
           {
      "code": "rb1223",
      "dduration": 332 ,
      "clientname": "RBC"
               },
           {
      "code": "de541hg",
      "dduration": 140 ,
      "clientname": "Desjardins"
               }],
    "competencies": ["R","redhat","php","oracle","azure"]
  },
  {
    "_id": 3 ,
    "consultantnbr": 5468424,
    "hiredate": "16-05-2019",
    "status": "permanent",
    "project": [{
      "code": "ai98bg",
      "dduration": 89 ,
      "clientname": "Airbus"
               },
           {
      "code": "bo223",
      "dduration": 332 ,
      "clientname": "Boeing"
               },
           {
      "code": "bm541hg",
      "dduration": 140 ,
      "clientname": "Bombardier"
               }],
    "competencies": ["C","C++","python","sql"]
  }
]);


// une operation de update et une operation de suppression
db.consultants.updateOne(
  {"_id": 2 },
  {$set:{"status":"permanent"}}
  
  );

db.consultants.deleteOne(
  {"_id":3}
  );
  
  