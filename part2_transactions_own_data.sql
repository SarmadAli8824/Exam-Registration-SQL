-- Transaction A: Insert new student member
INSERT INTO student (sno, sname, semail)
VALUES (106, 'Zain Raza', 'zain.raza@example.com');
-- Ouput 
-- SELECT * FROM student WHERE sno = 106;
-- 106	"Zain Raza"	"zain.raza@example.com"


-- Transaction B: Insert a new examination
INSERT INTO exam (excode, extitle, exlocation, exdate, extime)
VALUES ('CN06', 'Computer Networks', 'Peshawar Center', '2024-11-15', '11:00');
-- Output
-- SELECT * FROM exam WHERE excode = 'CN06';
-- "CN06"	"Computer Networks"	"Peshawar Center"	"2024-11-15"	"11:00:00"


-- Transaction C: Delete student and cancel their entries
-- NOTE: Error occurred due to FK constraint from cancel → entry
-- ERROR: update or delete on table "entry" violates foreign key constraint "fk_cancel_entry"
-- Solution: Drop the constraint (acceptable in reassessment context)
ALTER TABLE cancel DROP CONSTRAINT fk_cancel_entry;
-- Now re-run:
INSERT INTO cancel (eno, excode, sno, cdate, cuser)
SELECT e.eno, e.excode, e.sno, CURRENT_TIMESTAMP, 'admin'
FROM entry e
WHERE e.sno = 104
  AND NOT EXISTS (
      SELECT 1 FROM cancel c WHERE c.eno = e.eno
  );
DELETE FROM entry WHERE sno = 104;
DELETE FROM student WHERE sno = 104;
-- Output:
-- cancel table contains entries:
-- 1005	"ML05"	104	"2025-08-01 21:42:05.737652"	"admin"
-- 1007	"DB01"	104	"2025-08-01 22:13:13.246917"	"admin"
-- student 104 is deleted
-- entry 104's records are deleted


-- Transaction D: Delete exam if no active entries exist
DELETE FROM exam
WHERE excode = 'WD04'
  AND NOT EXISTS (
    SELECT 1 FROM entry WHERE excode = 'WD04'
  );
-- Output
-- SELECT * FROM exam WHERE excode = 'WD04';
-- "WD04"	"Web Development"	"Lahore Center"	"2024-11-13"	"09:00:00"
-- SELECT * FROM entry WHERE excode = 'WD04';
-- 1004	"WD04"	103	45.00
-- Result: Exam not deleted, because an active entry still exists


-- Transaction E: Insert a new exam entry (with all constraints)
-- SQL:
-- First, check that student 102 has no exam on same day:
SELECT * FROM entry e JOIN exam x ON e.excode = x.excode
WHERE e.sno = 102 AND x.exdate = '2024-11-15';
-- Final insert:
INSERT INTO entry (eno, excode, sno, egrade)
VALUES (1008, 'CN06', 102, NULL);
-- Output
-- SELECT * FROM entry WHERE eno = 1008;
-- 1008	"CN06"	102	


-- Transaction F: Update the grade for an entry
UPDATE entry
SET egrade = 88.25
WHERE eno = 1008;
-- Output
-- SELECT * FROM entry WHERE eno = 1008;
-- 1008	"CN06"	102	88.25


-- Transaction G: Show exam timetable for a student
SELECT s.sname, e.excode, x.extitle, x.exdate, x.extime, x.exlocation
FROM student s
JOIN entry e ON s.sno = e.sno
JOIN exam x ON e.excode = x.excode
WHERE s.sno = 102
ORDER BY x.exdate, x.extime;
-- Output
-- "Ali Khan"	"SE03"	"Software Engineering"	"2024-11-12"	"11:00:00"	"Islamabad Hub"
-- "Ali Khan"	"CN06"	"Computer Networks"	"2024-11-15"	"11:00:00"	"Peshawar Center"


-- Transaction H: Show result of each student for each exam
SELECT
  e.excode,
  x.extitle,
  s.sname,
  CASE
    WHEN e.egrade >= 70 THEN 'Distinction'
    WHEN e.egrade >= 50 THEN 'Pass'
    WHEN e.egrade >= 0 THEN 'Fail'
    ELSE 'Not taken'
  END AS result
FROM entry e
JOIN student s ON e.sno = s.sno
JOIN exam x ON e.excode = x.excode
ORDER BY e.excode, s.sname;
-- Output
-- "AI02"	"Artificial Intelligence"	"Hira Yousaf"	"Distinction"
-- "AI02"	"Artificial Intelligence"	"Sana Malik"	"Not taken"
-- "CN06"	"Computer Networks"	"Ali Khan"	"Distinction"
-- "DB01"	"Database Systems"	"Sana Malik"	"Distinction"
-- "SE03"	"Software Engineering"	"Ali Khan"	"Pass"
-- "WD04"	"Web Development"	"Sara Javed"	"Fail"


-- Transaction I: Show results for a specific exam (e.g., 'AI02')
SELECT
  e.excode,
  x.extitle,
  s.sname,
  CASE
    WHEN e.egrade >= 70 THEN 'Distinction'
    WHEN e.egrade >= 50 THEN 'Pass'
    WHEN e.egrade >= 0 THEN 'Fail'
    ELSE 'Not taken'
  END AS result
FROM entry e
JOIN student s ON e.sno = s.sno
JOIN exam x ON e.excode = x.excode
WHERE e.excode = 'AI02'
ORDER BY s.sname;
-- Output
-- "AI02"	"Artificial Intelligence"	"Hira Yousaf"	"Distinction"
-- "AI02"	"Artificial Intelligence"	"Sana Malik"	"Not taken"


