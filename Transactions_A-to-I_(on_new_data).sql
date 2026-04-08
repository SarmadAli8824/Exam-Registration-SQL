--A1
INSERT INTO student (sno, sname, semail)
VALUES (600, 'Liza, F.', 'ffl@myhome.com');

--A2
INSERT INTO student (sno, sname, semail)
VALUES (100, 'Perez, B.', 'pb@myhome.com');
--B1
INSERT INTO exam (excode, extitle, exlocation, exdate, extime)
VALUES ('VB01', 'Visual Basic 1', 'Norwich', '2025-11-02', '09:00');
--B2
INSERT INTO exam (excode, extitle, exlocation, exdate, extime)
VALUES ('VB03', 'Visual Basic 3', 'London', '2024-11-03', '19:00');

--C1
-- Step 1: Copy cancelled entries to cancel table
INSERT INTO cancel (eno, excode, sno, cuser)
SELECT eno, excode, sno, 'system'
FROM entry
WHERE sno = 200;

-- Step 2: Delete student
DELETE FROM student WHERE sno = 200;


--C2
SELECT * FROM cancel ORDER BY eno;

--D1
DELETE FROM exam WHERE excode = 'VB01';

--D2
DELETE FROM exam WHERE excode = 'PYTH';
--D3
SELECT * FROM exam ORDER BY excode;

--E1
INSERT INTO entry (eno, excode, sno)
VALUES (10, 'VB02', 400);

--E2
INSERT INTO entry (eno, excode, sno)
VALUES (11, 'VB02', 100);
--E3
INSERT INTO entry (eno, excode, sno)
VALUES (12, 'VB02', 500);

--F1
UPDATE entry
SET egrade = 60
WHERE excode = 'XQ02' AND sno = 200;
--F2
UPDATE entry
SET egrade = 60
WHERE eno = 99;
--F3
UPDATE entry
SET egrade = 110
WHERE eno = 9;
--F4
SELECT * FROM entry ORDER BY eno;




--G
SELECT 
    s.sname,
    e.excode,
    ex.extitle,
    ex.exlocation,
    ex.exdate,
    ex.extime
FROM
    student s
JOIN
    entry e ON s.sno = e.sno
JOIN
    exam ex ON e.excode = ex.excode
WHERE
    s.sno = 100
ORDER BY
    ex.exdate, ex.extime;





--H
SELECT 
    ex.excode,
    ex.extitle,
    s.sname,
    CASE
        WHEN e.egrade IS NULL THEN 'Not taken'
        WHEN e.egrade >= 70 THEN 'Distinction'
        WHEN e.egrade >= 50 THEN 'Pass'
        WHEN e.egrade < 50 THEN 'Fail'
    END AS result
FROM
    entry e
JOIN exam ex ON e.excode = ex.excode
JOIN student s ON e.sno = s.sno
ORDER BY ex.excode, s.sname;




--I
SELECT 
    ex.excode,
    ex.extitle,
    s.sname,
    CASE
        WHEN e.egrade IS NULL THEN 'Not taken'
        WHEN e.egrade >= 70 THEN 'Distinction'
        WHEN e.egrade >= 50 THEN 'Pass'
        WHEN e.egrade < 50 THEN 'Fail'
    END AS result
FROM
    entry e
JOIN exam ex ON e.excode = ex.excode
JOIN student s ON e.sno = s.sno
WHERE
    ex.excode = 'VB02'
ORDER BY
    s.sname;