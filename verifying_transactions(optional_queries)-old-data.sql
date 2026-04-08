SELECT * FROM student WHERE sno = 106;

SELECT * FROM exam WHERE excode = 'CN06';

-- Invalid: Duplicate excode (should fail)
INSERT INTO exam (excode, extitle, exlocation, exdate, extime)
VALUES ('CN06', 'New Title', 'Somewhere', '2024-11-20', '12:00');

-- Invalid: Non-November date (should fail)
INSERT INTO exam (excode, extitle, exlocation, exdate, extime)
VALUES ('CN07', 'Wrong Date Test', 'Lahore', '2024-10-15', '11:00');

-- Invalid: Time before 09:00 (should fail)
INSERT INTO exam (excode, extitle, exlocation, exdate, extime)
VALUES ('CN08', 'Too Early', 'Lahore', '2024-11-10', '08:00');




-- Check student is gone
SELECT * FROM student WHERE sno = 104;

-- Check entries are removed
SELECT * FROM entry WHERE sno = 104;

-- Check cancel table now has new records for that student
SELECT * FROM cancel WHERE sno = 104;


-- Check if exam was deleted
SELECT * FROM exam WHERE excode = 'WD04';

-- Check if any entries still exist for this exam
SELECT * FROM entry WHERE excode = 'WD04';

-- Should fail due to CHECK constraint
UPDATE entry SET egrade = 110 WHERE eno = 1008;
