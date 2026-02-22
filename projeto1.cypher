// regras (contrainsts) para garantir a unicidade dos nós
CREATE CONSTRAINT pk_movie
FOR (m:Movie)
REQUIRE m.id IS NODE KEY;

CREATE CONSTRAINT pk_series
FOR (s:Series)
REQUIRE s.id IS NODE KEY;

CREATE CONSTRAINT pk_user
FOR (u:User)
REQUIRE u.id IS NODE KEY;

CREATE CONSTRAINT pk_person
FOR (p:Person)
REQUIRE p.id IS NODE KEY;

//**** criando filmes ****

// filme 1
MERGE (a:Person:Actor {id: 1})
  ON CREATE SET a.name = "Christian Bale"

MERGE (d:Person:Director {id: 2})
  ON CREATE SET d.name = "Christopher Nolan"

MERGE (m:Movie {id: 1})
  ON CREATE SET m.name = "Batman"

MERGE (a)-[r1:ACTED_IN]->(m)
  ON CREATE SET r1.role = "Bruce Wayne"

MERGE (d)-[r2:DIRECTED]->(m);

// filme 2
MERGE (a:Person:Actor {id: 3})
  ON CREATE SET a.name = "Amy Adams"

MERGE (d:Person:Director {id: 2})
  ON CREATE SET d.name = "Denis Villeneuve"

MERGE (m:Movie {id: 6})
  ON CREATE SET m.name = "Arrival"

MERGE (a)-[r1:ACTED_IN]->(m)
  ON CREATE SET r1.role = "Louise Banks"

MERGE (d)-[r2:DIRECTED]->(m);

// filme 3
MERGE (a:Person:Actor {id: 5})
  ON CREATE SET a.name = "Leonardo DiCaprio"

MERGE (d:Person:Director {id: 6})
  ON CREATE SET d.name = "Martin Scorsese"

MERGE (m:Movie {id: 3})
  ON CREATE SET m.name = "The Wolf of Wall Street"

MERGE (a)-[r1:ACTED_IN]->(m)
  ON CREATE SET r1.role = "Jordan Belfort"

MERGE (d)-[r2:DIRECTED]->(m);

// filme 4
MERGE (a:Person:Actor {id: 7})
  ON CREATE SET a.name = "Scarlett Johansson"

MERGE (d:Person:Director {id: 8})
  ON CREATE SET d.name = "Jon Favreau"

MERGE (m:Movie {id: 4})
  ON CREATE SET m.name = "Iron Man 2"

MERGE (a)-[r1:ACTED_IN]->(m)
  ON CREATE SET r1.role = "Natasha Romanoff"

MERGE (d)-[r2:DIRECTED]->(m);

// filme 5
MERGE (a:Person:Actor {id: 9})
  ON CREATE SET a.name = "Tom Hanks"

MERGE (d:Person:Director {id: 10})
  ON CREATE SET d.name = "Robert Zemeckis"

MERGE (m:Movie {id: 5})
  ON CREATE SET m.name = "Forrest Gump"

MERGE (a)-[r1:ACTED_IN]->(m)
  ON CREATE SET r1.role = "Forrest Gump"

MERGE (d)-[r2:DIRECTED]->(m);

// filme 6
MERGE (a:Person:Actor {id: 11})
  ON CREATE SET a.name = "Natalie Portman"

MERGE (d:Person:Director {id: 12})
  ON CREATE SET d.name = "Darren Aronofsky"

MERGE (m:Movie {id: 6})
  ON CREATE SET m.name = "Black Swan"

MERGE (a)-[r1:ACTED_IN]->(m)
  ON CREATE SET r1.role = "Nina Sayers"

MERGE (d)-[r2:DIRECTED]->(m);

// filme 7
MERGE (a:Person:Actor {id: 13})
  ON CREATE SET a.name = "Keanu Reeves"

MERGE (d:Person:Director {id: 14})
  ON CREATE SET d.name = "Chad Stahelski"

MERGE (m:Movie {id: 7})
  ON CREATE SET m.name = "John Wick"

MERGE (a)-[r1:ACTED_IN]->(m)
  ON CREATE SET r1.role = "John Wick"

MERGE (d)-[r2:DIRECTED]->(m);

// filme 8
MERGE (a:Person:Actor {id: 15})
  ON CREATE SET a.name = "Emma Stone"

MERGE (d:Person:Director {id: 16})
  ON CREATE SET d.name = "Damien Chazelle"

MERGE (m:Movie {id: 8})
  ON CREATE SET m.name = "La La Land"

MERGE (a)-[r1:ACTED_IN]->(m)
  ON CREATE SET r1.role = "Mia Dolan"

MERGE (d)-[r2:DIRECTED]->(m);

// filme 9
MERGE (a:Person:Actor {id: 17})
  ON CREATE SET a.name = "Matt Damon"

MERGE (d:Person:Director {id: 18})
  ON CREATE SET d.name = "Ridley Scott"

MERGE (m:Movie {id: 9})
  ON CREATE SET m.name = "The Martian"

MERGE (a)-[r1:ACTED_IN]->(m)
  ON CREATE SET r1.role = "Mark Watney"

MERGE (d)-[r2:DIRECTED]->(m);

// filme 10
MERGE (a:Person:Actor {id: 19})
  ON CREATE SET a.name = "Jennifer Lawrence"

MERGE (d:Person:Director {id: 20})
  ON CREATE SET d.name = "Francis Lawrence"

MERGE (m:Movie {id: 10})
  ON CREATE SET m.name = "The Hunger Games"

MERGE (a)-[r1:ACTED_IN]->(m)
  ON CREATE SET r1.role = "Katniss Everdeen"

MERGE (d)-[r2:DIRECTED]->(m);


//**** criando series ****

// serie 1
MERGE (a:Person:Actor {id: 21})
  ON CREATE SET a.name = "Bryan Cranston"

MERGE (d:Person:Director {id: 22})
  ON CREATE SET d.name = "Vince Gilligan"

MERGE (s:Series {id: 1})
  ON CREATE SET s.name = "Breaking Bad"

MERGE (a)-[r1:ACTED_IN]->(s)
  ON CREATE SET r1.role = "Walter White"

MERGE (d)-[r2:DIRECTED]->(s);

// serie 2
MERGE (a:Person:Actor {id: 23})
  ON CREATE SET a.name = "Elisabeth Moss"

MERGE (d:Person:Director {id: 24})
  ON CREATE SET d.name = "Reed Morano"

MERGE (s:Series {id: 2})
  ON CREATE SET s.name = "The Handmaid's Tale"

MERGE (a)-[r1:ACTED_IN]->(s)
  ON CREATE SET r1.role = "June Osborne"

MERGE (d)-[r2:DIRECTED]->(s);

// serie 3
MERGE (a:Person:Actor {id: 25})
  ON CREATE SET a.name = "Kit Harington"

MERGE (d:Person:Director {id: 26})
  ON CREATE SET d.name = "David Benioff"

MERGE (s:Series {id: 3})
  ON CREATE SET s.name = "Game of Thrones"

MERGE (a)-[r1:ACTED_IN]->(s)
  ON CREATE SET r1.role = "Jon Snow"

MERGE (d)-[r2:DIRECTED]->(s);

// serie 4
MERGE (a:Person:Actor {id: 27})
  ON CREATE SET a.name = "Millie Bobby Brown"

MERGE (d:Person:Director {id: 28})
  ON CREATE SET d.name = "The Duffer Brothers"

MERGE (s:Series {id: 4})
  ON CREATE SET s.name = "Stranger Things"

MERGE (a)-[r1:ACTED_IN]->(s)
  ON CREATE SET r1.role = "Eleven"

MERGE (d)-[r2:DIRECTED]->(s);

// serie 5
MERGE (a:Person:Actor {id: 29})
  ON CREATE SET a.name = "Steve Carell"

MERGE (d:Person:Director {id: 30})
  ON CREATE SET d.name = "Greg Daniels"

MERGE (s:Series {id: 5})
  ON CREATE SET s.name = "The Office"

MERGE (a)-[r1:ACTED_IN]->(s)
  ON CREATE SET r1.role = "Michael Scott"

MERGE (d)-[r2:DIRECTED]->(s);

// serie 6
MERGE (a:Person:Actor {id: 31})
  ON CREATE SET a.name = "Emilia Clarke"

MERGE (d:Person:Director {id: 32})
  ON CREATE SET d.name = "David Benioff"

MERGE (s:Series {id: 6})
  ON CREATE SET s.name = "Game of Thrones: Prequel"

MERGE (a)-[r1:ACTED_IN]->(s)
  ON CREATE SET r1.role = "Young Daenerys"

MERGE (d)-[r2:DIRECTED]->(s);

// serie 7
MERGE (a:Person:Actor {id: 33})
  ON CREATE SET a.name = "Peter Dinklage"

MERGE (d:Person:Director {id: 34})
  ON CREATE SET d.name = "Miguel Sapochnik"

MERGE (s:Series {id: 7})
  ON CREATE SET s.name = "Game of Thrones: Spin-off"

MERGE (a)-[r1:ACTED_IN]->(s)
  ON CREATE SET r1.role = "Tyrion Lannister"

MERGE (d)-[r2:DIRECTED]->(s);

// serie 8
MERGE (a:Person:Actor {id: 35})
  ON CREATE SET a.name = "Sandra Oh"

MERGE (d:Person:Director {id: 36})
  ON CREATE SET d.name = "Shonda Rhimes"

MERGE (s:Series {id: 8})
  ON CREATE SET s.name = "Killing Eve"

MERGE (a)-[r1:ACTED_IN]->(s)
  ON CREATE SET r1.role = "Eve Polastri"

MERGE (d)-[r2:DIRECTED]->(s);

// serie 9
MERGE (a:Person:Actor {id: 37})
  ON CREATE SET a.name = "Henry Cavill"

MERGE (d:Person:Director {id: 38})
  ON CREATE SET d.name = "Jason Brown"

MERGE (s:Series {id: 9})
  ON CREATE SET s.name = "The Witcher"

MERGE (a)-[r1:ACTED_IN]->(s)
  ON CREATE SET r1.role = "Geralt of Rivia"

MERGE (d)-[r2:DIRECTED]->(s);

// serie 10
MERGE (a:Person:Actor {id: 39})
  ON CREATE SET a.name = "Millie Bobby Brown"

MERGE (d:Person:Director {id: 40})
  ON CREATE SET d.name = "Brian Yorkey"

MERGE (s:Series {id: 10})
  ON CREATE SET s.name = "Enola Holmes: Series"

MERGE (a)-[r1:ACTED_IN]->(s)
  ON CREATE SET r1.role = "Enola Holmes"

MERGE (d)-[r2:DIRECTED]->(s);


// genero 1

MERGE (g:Genre {id: 1})
  ON CREATE SET g.name = "Action"

MERGE (m1:Movie {id: 1})
MERGE (m1)-[:IN_GENRE]->(g)

MERGE (m4:Movie {id: 4})
MERGE (m4)-[:IN_GENRE]->(g)

MERGE (m7:Movie {id: 7})
MERGE (m7)-[:IN_GENRE]->(g);



MERGE (g:Genre {id: 2})
  ON CREATE SET g.name = "Sci-Fi"

MERGE (m6:Movie {id: 6})
MERGE (m6)-[:IN_GENRE]->(g)

MERGE (m9:Movie {id: 9})
MERGE (m9)-[:IN_GENRE]->(g)

MERGE (s9:Series {id: 9})
MERGE (s9)-[:IN_GENRE]->(g);

// usuarios

MERGE (u:User {id: 1})
  ON CREATE SET u.name = "Alice"

MERGE (m1:Movie {id: 1})
MERGE (u)-[:WATCHED {rating: 5}]->(m1)
MERGE (m6:Movie {id: 6})
MERGE (u)-[:WATCHED {rating: 4}]->(m6);

MERGE (u:User {id: 2})
  ON CREATE SET u.name = "Bob"

MERGE (m3:Movie {id: 3})
MERGE (u)-[:WATCHED {rating: 5}]->(m3)
MERGE (s2:Series {id: 2})
MERGE (u)-[:WATCHED {rating: 4}]->(s2);

MERGE (u:User {id: 3})
  ON CREATE SET u.name = "Charlie"

MERGE (m5:Movie {id: 5})
MERGE (u)-[:WATCHED {rating: 5}]->(m5)
MERGE (s5:Series {id: 5})
MERGE (u)-[:WATCHED {rating: 4}]->(s5);

MERGE (u:User {id: 4})
  ON CREATE SET u.name = "David"

MERGE (m10:Movie {id: 10})
MERGE (u)-[:WATCHED {rating: 5}]->(m10)
MERGE (s8:Series {id: 8})
MERGE (u)-[:WATCHED {rating: 4}]->(s8);

MERGE (u:User {id: 5})
  ON CREATE SET u.name = "Eve"

MERGE (m2:Movie {id: 2})
MERGE (u)-[:WATCHED {rating: 5}]->(m2)
MERGE (s4:Series {id: 4})
MERGE (u)-[:WATCHED {rating: 4}]->(s4);

MERGE (u:User {id: 6})
  ON CREATE SET u.name = "Frank"

MERGE (m4:Movie {id: 4})
MERGE (u)-[:WATCHED {rating: 5}]->(m4)
MERGE (s1:Series {id: 1})
MERGE (u)-[:WATCHED {rating: 4}]->(s1)
MERGE (s3:Series {id: 3})
MERGE (u)-[:WATCHED {rating: 3}]->(s3);

MERGE (u:User {id: 7})
  ON CREATE SET u.name = "Grace"

MERGE (m7:Movie {id: 7})
MERGE (u)-[:WATCHED {rating: 5}]->(m7)
MERGE (s6:Series {id: 6})
MERGE (u)-[:WATCHED {rating: 4}]->(s6)
MERGE (s7:Series {id: 7})
MERGE (u)-[:WATCHED {rating: 3}]->(s7);

MERGE (u:User {id: 8})
  ON CREATE SET u.name = "Hannah"

MERGE (m8:Movie {id: 8})
MERGE (u)-[:WATCHED {rating: 5}]->(m8)
MERGE (s8:Series {id: 8})
MERGE (u)-[:WATCHED {rating: 4}]->(s8);

MERGE (u:User {id: 9})
  ON CREATE SET u.name = "Ian"

MERGE (m9:Movie {id: 9})
MERGE (u)-[:WATCHED {rating: 5}]->(m9)
MERGE (s9:Series {id: 9})
MERGE (u)-[:WATCHED {rating: 4}]->(s9);

MERGE (u:User {id: 10})
  ON CREATE SET u.name = "Jack"

MERGE (m10:Movie {id: 10})
MERGE (u)-[:WATCHED {rating: 5}]->(m10)
MERGE (s10:Series {id: 10})
MERGE (u)-[:WATCHED {rating: 4}]->(s10);