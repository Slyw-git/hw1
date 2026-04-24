-- In this assignment, you'll be building the domain model, database 
-- structure, and data for "KMDB" (the Kellogg Movie Database).
-- The end product will be a report that prints the movies and the 
-- top-billed cast for each movie in the database.

-- Requirements/assumptions
--
-- - The database will have three movies in it to start – the three films
--   that make up Christopher Nolan's Batman trilogy.
-- - Movie data includes the movie title, year released, MPAA rating,
--   and studio.
-- - There are many studios, and each studio produces many movies, but
--   a movie belongs to a single studio.
-- - An actor can be in multiple movies.
-- - An actor is represented by an agent.
-- - Everything you need to do in this assignment is marked with TODO!
-- * Note rubric explanation for appropriate use of external resources.

-- User stories
--
-- - As a guest, I want to see a list of movies with the title, year released,
--   MPAA rating, and studio information.
-- - As a guest, I want to see the movies which a single studio has produced.
-- - As a guest, I want to see each movie's cast including each actor's
--   name and the name of the character they portray.
-- - As a guest, I want to see the movies which a single actor has acted in.
-- -m
-- - As an agent, I want to see only the list of actors I represent.
-- * Note: The "guest" user role represents the experience prior to logging-in
--   to an app and typically does not have a corresponding database table.

-- Deliverables
-- 
-- There are five deliverables for this assignment, all delivered as part of
-- this repository and submitted via GitHub and Canvas:
--
-- - An ERD (entity relationship diagram) illustrating the entities and
--   relationships in this data model.
-- - Implementation of the ERD via CREATE TABLE statements for each
--   model/table. Include DROP TABLE IF EXISTS statements for each
--   table, so that each run of this script starts with a blank database.
-- - Insertion of initial sample data into tables.
-- - Selection of data, so that something similar to the sample "report"
--   below can be achieved.

-- Rubric
--
-- 1. Domain model / ERD - 6 points
-- - Draw an ERD (entity relationship diagram) with and add it as a file
--   named "erd" (any image file extension type is acceptable).
-- - Think about how the domain model needs to reflect the
--   "real world" entities and the relationships with each other. 
--   Hint #1: It's not just a single table that contains everything in the 
--   expected output. There are multiple real world entities and
--   relationships including at least one many-to-many relationship.
--   Hint #2: Do NOT name one of your models/tables “cast” or “casts”; this 
--   is a reserved word in sqlite and will break your database! Instead, 
--   think of a better word to describe this concept; i.e. the relationship 
--   between an actor and the movie in which they act.
-- 2. Execution of the domain model (CREATE TABLE) - 4 points
-- - Follow best practices for table and column names
-- - Use correct data column types (i.e. TEXT/INTEGER)
-- - Use of the `model_id` naming convention for foreign key columns
-- 3. Insertion of data (INSERT statements) - 4 points
-- - Insert data into all the tables you've created.
-- 4. Modification of existing data (UPDATE statements) - 2 points
-- - Assign an agent as the representative of a single actor.
-- 5. "The report" (SELECT statements) - 4 points
-- - Write 3 `SELECT` statements to produce (a) list of movies with their studio,
--   (b) list of cast for each movie, and (c) list of actors the "agent" (i.e. user)
--   is assigned to represent. See the "TODO" sections below and the sample output.
--   You will need to read data from multiple tables in each `SELECT` statement.
--   Formatting does not matter.
-- 6. Using external resources for help with the assignment (including colleagues, AI, internet search, etc):
-- - Engineers look to colleagues and the internet all the time when building software.
--   You are welcome to do the same. However, the solution you submit must utilize
--   the skills and strategies covered in class. Alternate solutions which do not demonstrate
--   an understanding of the approaches used in class will receive significant deductions.
--   Any concern should be raised with faculty prior to assignment due date.

-- Submission
-- 
-- - "Use this template" to create a brand-new "hw1" repository in your
--   personal GitHub account, e.g. https://github.com/<USERNAME>/hw1
-- - Do the assignment, committing and syncing often
-- - When done, commit and sync a final time, before submitting the GitHub
--   URL for the finished "hw1" repository as the "Website URL" for the 
--   Homework 1 assignment in Canvas

-- Successful sample output is as shown:

-- Turns column mode on but headers off
.mode column
.headers off

-- Drop existing tables, so you'll start fresh each time this script is run.
-- TODO!
DROP TABLE IF EXISTS Role;
DROP TABLE IF EXISTS Actor_info;
DROP TABLE IF EXISTS Movie;
DROP TABLE IF EXISTS Studio;
DROP TABLE IF EXISTS Agent;

-- Create new tables, according to your domain model
-- TODO!
CREATE TABLE Movie (
    movie_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    year_release INTEGER NOT NULL,
    MPAA_rating TEXT NOT NULL,
    studio_id INTEGER NOT NULL
);
CREATE TABLE Role (
    role_id INTEGER PRIMARY KEY,
    movie_id INTEGER NOT NULL,
    actor_id INTEGER NOT NULL,
    role_name TEXT NOT NULL
);

CREATE TABLE Actor_info (
    actor_id INTEGER PRIMARY KEY,
    actor_name TEXT NOT NULL,
    agent_id INTEGER 
);

CREATE TABLE Studio (
    studio_id INTEGER PRIMARY KEY,
    studio_name TEXT NOT NULL
);

CREATE TABLE Agent (
    agent_id INTEGER PRIMARY KEY,
    agent_name TEXT NOT NULL
);
-- Insert data into your database that reflects the sample data shown above
-- Use hard-coded foreign key IDs when necessary
-- TODO!
INSERT INTO Studio (studio_id, studio_name) VALUES (1, 'Warner Bros.');
INSERT INTO Agent (agent_id, agent_name) VALUES (1, 'A');
INSERT INTO Agent (agent_id, agent_name) VALUES (2, 'B');
INSERT INTO Agent (agent_id, agent_name) VALUES (3, 'C');
INSERT INTO Agent (agent_id, agent_name) VALUES (4, 'D');
INSERT INTO Agent (agent_id, agent_name) VALUES (5, 'E');
INSERT INTO Movie (movie_id, title, year_release, MPAA_rating, studio_id) VALUES (1, 'Batman Begins', 2005, 'PG-13', 1);
INSERT INTO Movie (movie_id, title, year_release, MPAA_rating, studio_id) VALUES (2, 'The Dark Knight', 2008, 'PG-13', 1);
INSERT INTO Movie (movie_id, title, year_release, MPAA_rating, studio_id) VALUES (3, 'The Dark Knight Rises', 2012, 'PG-13', 1);
INSERT INTO Actor_info (actor_id, actor_name) VALUES (1, 'Christian Bale');
INSERT INTO Actor_info (actor_id, actor_name) VALUES (2, 'Michael Caine');
INSERT INTO Actor_info (actor_id, actor_name) VALUES (3, 'Liam Neeson');
INSERT INTO Actor_info (actor_id, actor_name) VALUES (4, 'Katie Holmes');
INSERT INTO Actor_info (actor_id, actor_name) VALUES (5, 'Gary Oldman');
INSERT INTO Actor_info (actor_id, actor_name) VALUES (6, 'Heath Ledger');
INSERT INTO Actor_info (actor_id, actor_name) VALUES (7, 'Aaron Eckhart');
INSERT INTO Actor_info (actor_id, actor_name) VALUES (8, 'Maggie Gyllenhaal');
INSERT INTO Actor_info (actor_id, actor_name) VALUES (9, 'Tom Hardy');
INSERT INTO Actor_info (actor_id, actor_name) VALUES (10, 'Joseph Gordon-Levitt');
INSERT INTO Actor_info (actor_id, actor_name) VALUES (11, 'Anne Hathaway');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (1, 1, 1, 'Bruce Wayne');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (2, 1, 2, 'Alfred');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (3, 1, 3, 'Ra''s Al Ghul');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (4, 1, 4, 'Rachel Dawes');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (5, 1, 5, 'Commissioner Gordon');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (6, 2, 1, 'Bruce Wayne');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (7, 2, 6, 'Joker');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (8, 2, 7, 'Harvey Dent');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (9, 2, 2, 'Alfred');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (10, 2, 8, 'Rachel Dawes');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (11, 3, 1, 'Bruce Wayne');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (12, 3, 5, 'Commissioner Gordon');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (13, 3, 9, 'Bane');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (14, 3, 10, 'John Blake');
INSERT INTO Role (role_id, movie_id, actor_id, role_name) VALUES (15, 3, 11, 'Selina Kyle');


-- STEP 4 UPDATING 
UPDATE Actor_info SET agent_id = 1 WHERE actor_id = 1;
-- Prints a header for the movies output
.print "Movies"
.print "======"
.print ""

-- ***TODO!***
SELECT Movie.title, Movie.year_release, Movie.MPAA_rating, Studio.studio_name
FROM Movie
JOIN Studio ON Movie.studio_id = Studio.studio_id;
-- The SQL statement for the movies output goes here.

-- Example output:
-- Movies
-- ======
-- Batman Begins          2005           PG-13  Warner Bros.
-- The Dark Knight        2008           PG-13  Warner Bros.
-- The Dark Knight Rises  2012           PG-13  Warner Bros.

-- Prints a header for the cast output
.print ""
.print "Top Cast"
.print "========"
.print ""

-- ***TODO!***
Select Movie.title, Actor_info.actor_name, Role.role_name from Role
JOIN Movie on Role.movie_id=movie.movie_id
Join Actor_info on Role.actor_id=Actor_info.actor_id;

-- The SQL statement for the cast output goes here.

-- Example output:
-- Top Cast
-- ========
-- Batman Begins          Christian Bale        Bruce Wayne
-- Batman Begins          Michael Caine         Alfred
-- Batman Begins          Liam Neeson           Ra's Al Ghul
-- Batman Begins          Katie Holmes          Rachel Dawes
-- Batman Begins          Gary Oldman           Commissioner Gordon
-- The Dark Knight        Christian Bale        Bruce Wayne
-- The Dark Knight        Heath Ledger          Joker
-- The Dark Knight        Aaron Eckhart         Harvey Dent
-- The Dark Knight        Michael Caine         Alfred
-- The Dark Knight        Maggie Gyllenhaal     Rachel Dawes
-- The Dark Knight Rises  Christian Bale        Bruce Wayne
-- The Dark Knight Rises  Gary Oldman           Commissioner Gordon
-- The Dark Knight Rises  Tom Hardy             Bane
-- The Dark Knight Rises  Joseph Gordon-Levitt  John Blake
-- The Dark Knight Rises  Anne Hathaway         Selina Kyle

-- Prints a header for the agent's list of represented actors
.print ""
.print "Represented by agent"
.print "===================="
.print ""





-- ***TODO!***
-- The SQL statement for the represented actor(s) output goes here.
SELECT Actor_info.actor_name
FROM Actor_info
JOIN Agent ON Actor_info.agent_id = Agent.agent_id
WHERE Agent.agent_id = 1;

-- Example output:
-- Represented by agent
-- ====================
-- Christian Bale
