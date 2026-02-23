USE powerlifting;

SHOW TABLES;

# Settings to allow CSV importing:
SHOW GLOBAL VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

#NOTE: Update files paths below to match your local directory before running

#Importing and checking table: power_lifting
LOAD DATA LOCAL INFILE "C:/Users/NohaKhaled/Desktop/DataAnalysis/Projects/PowerLifting SmallerDataBase/powerlifting_RawData.csv"
INTO TABLE power_lifting
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(MeetID, FullName, Sex, Equipment, Age, Division, BodyWeight, Weight, Squat4Kg, BestSquatKg, Bench4Kg, BestBenchKg, Deadlift4Kg, BestDeadliftKg, TotalKg, Place, Wilks)
;

SELECT COUNT(*)
FROM power_lifting;

SELECT *
FROM power_lifting
LIMIT 10;

#Importing and checking table: meets
LOAD DATA LOCAL INFILE "C:/Users/NohaKhaled/Desktop/DataAnalysis/Projects/PowerLifting SmallerDataBase/meets.csv"
INTO TABLE meets
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(MEETID, MeetPath, Federation, Date, MeetCountry, MeetState, MeetTown, MeetName)
;

SELECT COUNT(*)
FROM meets;

SELECT *
FROM meets
LIMIT 100;

---
SELECT *
FROM power_lifting
LIMIT 100;
---
#Column: Age, has the wrong decimal type. Currently (3,2), should be (5,2)
ALTER TABLE power_lifting
MODIFY Column Age DECIMAL(5,2);

TRUNCATE TABLE power_lifting;

---
#Some definitions - table: power lifting
/*
BodyWeight is the weight of the person
Weight is the weight group the person is competing in
Columns with '4KG' are for the record breaking attempts - they don't count towards the TotalKG
TotalKG - total of: BestSquat + BestBench + BestDeadlift
Place - place scored in group/equipment/division
Wilks - coefficient used to compare relative strength of lifters across body weights and genders [like a normalization thing]. 
	The higher, the stronger a person is.
    Beginner: ~120–250
	Intermediate: ~250–350
	Advanced/National Level: ~350–450
	Elite/World Class: 500+
	All-Time Greats: 600+ (Extremely rare)
*/
---
#Issues found:
#1. Duplicates
#2. Negative Weights
#3. Divisions need standardizing
---
#Goal for project:
# -- Fix issues 
