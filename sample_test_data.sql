-- STUDENT DATA
INSERT INTO student (sno, sname, semail) VALUES
(101, 'Sana Malik', 'sana@example.com'),
(102, 'Ali Khan', 'ali.k@example.com'),
(103, 'Sara Javed', 'sara.j@example.com'),
(104, 'Bilal Arif', 'bilal.arif@example.com'),
(105, 'Hira Yousaf', 'hira.y@example.com');

-- EXAM DATA
INSERT INTO exam (excode, extitle, exlocation, exdate, extime) VALUES
('DB01', 'Database Systems', 'Lahore Center', '2024-11-10', '10:00'),
('AI02', 'Artificial Intelligence', 'Karachi Hall', '2024-11-11', '14:00'),
('SE03', 'Software Engineering', 'Islamabad Hub', '2024-11-12', '11:00'),
('WD04', 'Web Development', 'Lahore Center', '2024-11-13', '09:00'),
('ML05', 'Machine Learning', 'Karachi Hall', '2024-11-14', '16:00');

-- ENTRY DATA
INSERT INTO entry (eno, excode, sno, egrade) VALUES
(1001, 'DB01', 101, 85.00),
(1002, 'AI02', 101, NULL),  -- Not yet attended
(1003, 'SE03', 102, 68.50),
(1004, 'WD04', 103, 45.00),
(1005, 'ML05', 104, NULL),
(1006, 'AI02', 105, 77.25),
(1007, 'DB01', 104, 52.75);

-- CANCEL DATA
INSERT INTO cancel (eno, excode, sno, cdate, cuser) VALUES
(1005, 'ML05', 104, CURRENT_TIMESTAMP, 'admin');  -- Cancelled entry by user