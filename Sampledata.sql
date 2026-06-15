INSERT INTO Patients VALUES ('24CSB1A39', 'Mrinaal Gupta', 'Student', '1.8K Hostel', 19, 'Male', '6376912671');
INSERT INTO Patients VALUES ('23CSB0B01', 'Aditya Mehta', 'Student', '1.8K Hostel', 20, 'Male', '9876543210');
INSERT INTO Patients VALUES ('23EEB0A02', 'Vihaan Sharma', 'Student', 'Mega Hostel', 19, 'Male', '9876543211');
INSERT INTO Patients VALUES ('22ECB0B03', 'Ira Mishra', 'Student', 'Sarojini', 21, 'Female', '9876543212');
INSERT INTO Patients VALUES ('21BTB0A04', 'Anaya Reddy', 'Student', 'Priyadarshini', 22, 'Female', '9876543213');
INSERT INTO Patients VALUES ('24MNCB0B05', 'Jhanvi Verma', 'Student', '1.8K Hostel', 18, 'Female', '9876543214');
INSERT INTO Patients VALUES ('23MEB0A06', 'Shaurya Patel', 'Student', 'Mega Hostel', 20, 'Male', '9876543215');
INSERT INTO Patients VALUES ('23MMEB0B07', 'Ritika Yadav', 'Student', 'Sarojini', 20, 'Female', '9876543216');
INSERT INTO Patients VALUES ('22CEB0A08', 'Ayaan Joshi', 'Student', 'Priyadarshini', 21, 'Male', '9876543217');
INSERT INTO Patients VALUES ('21CSB0B09', 'Sneha Desai', 'Student', '1.8K Hostel', 22, 'Female', '9876543218');
INSERT INTO Patients VALUES ('24EEB0A10', 'Manav Singh', 'Student', 'Mega Hostel', 19, 'Male', '9876543219');
INSERT INTO Patients VALUES ('P_01', 'Prof. Ravi Kumar', 'Faculty', 'Staff Quarters', 45, 'Male', '9999990001');
INSERT INTO Patients VALUES ('P_02', 'Prof. Sneha Iyer', 'Faculty', 'Staff Quarters', 42, 'Female', '9999990003');
INSERT INTO Patients VALUES ('W_01', 'Mohan Sahu', 'Staff', 'Staff Quarters', 35, 'Male', '8888880005');

INSERT INTO Doctors VALUES ('D001', 'Dr. Ramesh Kumar', 'General Physician', '9988776655');
INSERT INTO Doctors VALUES ('D002', 'Dr. Priya Singh', 'Orthopedics', '9988776644');
INSERT INTO Doctors VALUES ('D003', 'Dr. A.K. Sharma', 'ENT Specialist', '9988776633');

INSERT INTO Medicines VALUES ('M101', 'Paracetamol 500mg', 60, 0, NULL, TO_DATE('2025-12-31', 'YYYY-MM-DD'));
INSERT INTO Medicines VALUES ('M102', 'Amoxicillin 250mg', 500, 0, NULL, TO_DATE('2026-08-15', 'YYYY-MM-DD'));
INSERT INTO Medicines VALUES ('M103', 'Cough Syrup', 150, 0, NULL, TO_DATE('2026-01-10', 'YYYY-MM-DD'));

INSERT INTO Appointments VALUES (1, '23CSB0B01', 'D001', TRUNC(SYSDATE), 1, 'Completed');
INSERT INTO Appointments VALUES (2, 'P_01', 'D001', TRUNC(SYSDATE), 2, 'In-Consultation');
INSERT INTO Appointments VALUES (3, '24CSB1A39', 'D001', TRUNC(SYSDATE), 3, 'Waiting');
INSERT INTO Appointments VALUES (4, '21BTB0A04', 'D001', TRUNC(SYSDATE), 4, 'Waiting');
INSERT INTO Appointments VALUES (5, '22CEB0A08', 'D001', TRUNC(SYSDATE), 5, 'Waiting');

INSERT INTO Visits VALUES (101, '23EEB0A02', 'D001', SYSDATE - 4, 'Mild Headache');
INSERT INTO Prescriptions VALUES (501, 101, 'M101', 15);

INSERT INTO Visits VALUES (102, '22ECB0B03', 'D002', SYSDATE - 3, 'Body Ache');
INSERT INTO Prescriptions VALUES (502, 102, 'M101', 20);

INSERT INTO Visits VALUES (103, 'P_02', 'D001', SYSDATE - 1, 'Fever');
INSERT INTO Prescriptions VALUES (503, 103, 'M101', 15);

INSERT INTO Visits VALUES (201, '24CSB1A39', 'D003', SYSDATE - 0.5, 'Conjunctivitis');
INSERT INTO Visits VALUES (202, '23CSB0B01', 'D003', SYSDATE - 0.2, 'Conjunctivitis');
INSERT INTO Visits VALUES (203, '21CSB0B09', 'D003', SYSDATE, 'Conjunctivitis'); 

COMMIT;