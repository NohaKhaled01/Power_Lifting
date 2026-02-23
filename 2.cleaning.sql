#Issues:
#1. Duplicates
#2. Negative Weights
#3. Divisions need standardizing

---
#Creating backup tables
CREATE TABLE power_lifting_original LIKE power_lifting;

INSERT INTO power_lifting_original
SELECT *
FROM power_lifting
;

CREATE TABLE meets_original LIKE meets;

INSERT INTO meets_original
SELECT *
FROM meets
;
---
##Issue 1: Cleaning duplicates:
SELECT *
FROM power_lifting
LIMIT 100
;

-- Adding an ID column and setting it as a primary key for the table:
ALTER TABLE power_lifting
ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY FIRST
;

SELECT *
FROM power_lifting
LIMIT 100
;

#temp_table contains the non-duplicates values 
DELETE FROM power_lifting
WHERE id NOT IN 
	(
	SELECT min_id
    FROM (
		SELECT MIN(id) as min_id
		FROM power_lifting
		GROUP BY MeetID, FullName, Sex, Equipment, Age, Division, BodyWeight, Weight,
				Squat4Kg, BestSquatKg, Bench4Kg, BestBenchKg, 
				Deadlift4Kg, BestDeadliftKg, TotalKg, Place, Wilks
			) as temp_table
	)
;
--
##Issue 2: Correcting all negative values to positives:
#Columns: Squat4Kg, BestSquatKg, Bench4Kg, BestBenchKg, Deadlift4Kg, BestDeadliftKg

UPDATE power_lifting
SET Squat4KG = ABS(Squat4KG)
WHERE Squat4KG < 0
;

UPDATE power_lifting
SET BestSquatKg = ABS(BestSquatKg)
WHERE BestSquatKg < 0
;

UPDATE power_lifting
SET Bench4Kg = ABS(Bench4Kg)
WHERE Bench4Kg < 0
;

UPDATE power_lifting
SET BestBenchKg = ABS(BestBenchKg)
WHERE BestBenchKg < 0
;

UPDATE power_lifting
SET Deadlift4Kg = ABS(Deadlift4Kg)
WHERE Deadlift4Kg < 0
;

UPDATE power_lifting
SET BestDeadliftKg = ABS(BestDeadliftKg)
WHERE BestDeadliftKg < 0
;
--
##Issue 2.1: Trimming strings
# Note: I can't say if there's a need for this as I can't check 300K+ rows, but I am doing it anyways
UPDATE power_lifting
SET FullName = TRIM(FullName), Sex = TRIM(Sex), Equipment = TRIM(Equipment), Division = TRIM(Division), Place = TRIM(Place)
;







