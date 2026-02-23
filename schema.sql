CREATE DATABASE IF NOT EXISTS powerlifting;
USE powerlifting;

CREATE TABLE power_lifting (
MEETID int,
FullName varchar(50),
Sex varchar(1),
Equipment varchar(20),
Age decimal(5, 2),
Division varchar(50),
BodyWeight decimal(5,2),
Weight decimal(5, 2),
Squat4KG decimal(5,2),
BestSquatKg decimal(5,2),
Bench4Kg decimal(5,2),
BestBenchKg decimal(5,2),
Deadlift4Kg decimal(5,2),
BestDeadliftKg decimal(5,2),
TotalKg decimal(5,2),
Place varchar(10),
Wilks decimal(5,2)
);

CREATE TABLE meets (
MEETID int,
MeetPath varchar(50),
Federation varchar(50),
Date varchar(50),
MeetCountry varchar(50),
MeetState varchar(10),
MeetTown varchar(50),
MeetName varchar(1000)
);