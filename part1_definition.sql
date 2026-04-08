-- DROP TABLES IF THEY ALREADY EXIST (FOR CLEAN SETUP)
DROP TABLE IF EXISTS cancel;
DROP TABLE IF EXISTS entry;
DROP TABLE IF EXISTS exam;
DROP TABLE IF EXISTS student;

-- TABLE: student
CREATE TABLE student (
    sno INTEGER PRIMARY KEY,
    sname VARCHAR(200) NOT NULL,
    semail VARCHAR(200) UNIQUE NOT NULL
);

-- TABLE: exam
CREATE TABLE exam (
    excode CHAR(4) PRIMARY KEY,
    extitle VARCHAR(200) UNIQUE NOT NULL,
    exlocation VARCHAR(200) NOT NULL,
    exdate DATE NOT NULL CHECK (EXTRACT(MONTH FROM exdate) = 11), -- Must be November
    extime TIME NOT NULL CHECK (extime >= TIME '09:00' AND extime <= TIME '18:00')
);

-- TABLE: entry
CREATE TABLE entry (
    eno INTEGER PRIMARY KEY,
    excode CHAR(4) NOT NULL,
    sno INTEGER NOT NULL,
    egrade DECIMAL(5,2) CHECK (egrade >= 0 AND egrade <= 100),
    CONSTRAINT fk_exam FOREIGN KEY (excode) REFERENCES exam (excode) ON DELETE CASCADE,
    CONSTRAINT fk_student FOREIGN KEY (sno) REFERENCES student (sno) ON DELETE CASCADE,
    CONSTRAINT unique_exam_per_student UNIQUE (excode, sno)
);

-- TABLE: cancel
CREATE TABLE cancel (
    eno INTEGER NOT NULL,
    excode CHAR(4) NOT NULL,
    sno INTEGER NOT NULL,
    cdate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cuser VARCHAR(200) NOT NULL,
    PRIMARY KEY (eno),
    CONSTRAINT fk_cancel_entry FOREIGN KEY (eno) REFERENCES entry (eno)
);