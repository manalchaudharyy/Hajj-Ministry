CREATE DATABASE  HajjMinistryDB;
USE HajjMinistryDB;

CREATE TABLE TravelAgent (
    AgentID INT PRIMARY KEY AUTO_INCREMENT,
    AgentName VARCHAR(100) NOT NULL,
    ContactInfo VARCHAR(150)
);


CREATE TABLE GroupTbl (
    GroupID INT PRIMARY KEY AUTO_INCREMENT,
    GroupName VARCHAR(100),
    GroupLeaderName VARCHAR(100),
    AgentID INT,
    FOREIGN KEY (AgentID) REFERENCES TravelAgent(AgentID)
);

CREATE TABLE Pilgrim (
    PilgrimID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    CNIC VARCHAR(15) UNIQUE,
    PassportNumber VARCHAR(20) UNIQUE,
    Gender VARCHAR(10),
    DateOfBirth DATE,
    ContactNumber VARCHAR(20),
    Email VARCHAR(100),
    Nationality VARCHAR(50),
    GroupID INT,
    EmergencyContactName VARCHAR(100),
    EmergencyContactNumber VARCHAR(20),
    FOREIGN KEY (GroupID) REFERENCES GroupTbl(GroupID)
);

CREATE TABLE Flight (
    FlightID INT PRIMARY KEY AUTO_INCREMENT,
    FlightNumber VARCHAR(20),
    Airline VARCHAR(50),
    DepartureDate DATE,
    ArrivalDate DATE
);

CREATE TABLE PilgrimFlight (
    PilgrimID INT,
    FlightID INT,
    PRIMARY KEY (PilgrimID, FlightID),
    FOREIGN KEY (PilgrimID) REFERENCES Pilgrim(PilgrimID),
    FOREIGN KEY (FlightID) REFERENCES Flight(FlightID)
);

CREATE TABLE Accommodation (
    AccommodationID INT PRIMARY KEY AUTO_INCREMENT,
    Location VARCHAR(100), -- Mina, Arafat, Madinah
    Type VARCHAR(50), -- Hotel, Tent
    Capacity INT
);

CREATE TABLE PilgrimAccommodation (
    PilgrimID INT,
    AccommodationID INT,
    PRIMARY KEY (PilgrimID, AccommodationID),
    FOREIGN KEY (PilgrimID) REFERENCES Pilgrim(PilgrimID),
    FOREIGN KEY (AccommodationID) REFERENCES Accommodation(AccommodationID)
);

CREATE TABLE HealthRecord (
    RecordID INT PRIMARY KEY AUTO_INCREMENT,
    PilgrimID INT,
    VaccinationStatus VARCHAR(200),
    HealthConditions TEXT,
    LastCheckupDate DATE,
    FOREIGN KEY (PilgrimID) REFERENCES Pilgrim(PilgrimID)
);

CREATE TABLE Staff (
    StaffID INT PRIMARY KEY AUTO_INCREMENT,
    StaffName VARCHAR(100),
    Role VARCHAR(50),
    ContactInfo VARCHAR(100),
    Email VARCHAR(100),
    AssignedGroupID INT,
    FOREIGN KEY (AssignedGroupID) REFERENCES GroupTbl(GroupID)
);

CREATE TABLE Bus (
    BusID INT PRIMARY KEY AUTO_INCREMENT,
    BusNumber VARCHAR(20),
    Capacity INT,
    DriverName VARCHAR(100),
    ContactNumber VARCHAR(20)
);

CREATE TABLE BusRoute (
    RouteID INT PRIMARY KEY AUTO_INCREMENT,
    StartLocation VARCHAR(100),
    EndLocation VARCHAR(100),
    DistanceKM INT
);

CREATE TABLE BusAssignment (
    BusID INT,
    RouteID INT,
    PRIMARY KEY (BusID, RouteID),
    FOREIGN KEY (BusID) REFERENCES Bus(BusID),
    FOREIGN KEY (RouteID) REFERENCES BusRoute(RouteID)
);

CREATE TABLE PilgrimBus (
    PilgrimID INT,
    BusID INT,
    PRIMARY KEY (PilgrimID, BusID),
    FOREIGN KEY (PilgrimID) REFERENCES Pilgrim(PilgrimID),
    FOREIGN KEY (BusID) REFERENCES Bus(BusID)
);

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    PilgrimID INT,
    GroupID INT,
    PaymentDate DATE,
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(50),
    Status VARCHAR(20),
    FOREIGN KEY (PilgrimID) REFERENCES Pilgrim(PilgrimID),
    FOREIGN KEY (GroupID) REFERENCES GroupTbl(GroupID)
);


CREATE TABLE MedicalCamp (
    CampID INT PRIMARY KEY AUTO_INCREMENT,
    Location VARCHAR(100),
    Capacity INT,
    StaffInCharge INT,
    FOREIGN KEY (StaffInCharge) REFERENCES Staff(StaffID)
);

CREATE TABLE PilgrimMedicalVisit (
    VisitID INT PRIMARY KEY AUTO_INCREMENT,
    PilgrimID INT,
    CampID INT,
    VisitDate DATE,
    Diagnosis TEXT,
    Treatment TEXT,
    FOREIGN KEY (PilgrimID) REFERENCES Pilgrim(PilgrimID),
    FOREIGN KEY (CampID) REFERENCES MedicalCamp(CampID)
);
INSERT INTO TravelAgent (AgentName, ContactInfo) VALUES
('Al-Haram Travels', 'contact@alharamtravels.com'),
('SafePilgrim Services', 'info@safepilgrim.com'),
('Peaceful Journey', 'contact@peacefuljourney.com'),
('Blessed Path Tours', 'info@blessedpath.com'),
('Divine Steps Travel', 'contact@divinesteps.com');

-- Groups
INSERT INTO GroupTbl (GroupName, GroupLeaderName, AgentID) VALUES
('Group A', 'Ali Raza', 1),
('Group B', 'Fatima Zahra', 2),
('Group C', 'Omar Siddiqui', 3),
('Group D', 'Hassan Ali', 4),
('Group E', 'Maryam Khan', 5);

-- Pilgrims (around 30 new pilgrims with varied info)
INSERT INTO Pilgrim
(FullName, CNIC, PassportNumber, Gender, DateOfBirth, ContactNumber, Email, Nationality, GroupID, EmergencyContactName, EmergencyContactNumber) VALUES
('Ahmed Khan', '35202-34567-1', 'P12345678', 'Male', '1985-06-15', '03001234567', 'ahmed@example.com', 'Pakistani', 1, 'Bilal Khan', '03001112233'),
('Sara Malik', '35202-54321-2', 'P87654321', 'Female', '1990-09-20', '03007654321', 'sara@example.com', 'Pakistani', 2, 'Amir Malik', '03002223344'),
('Yusuf Ali', '35202-33456-3', 'P23456789', 'Male', '1978-12-05', '03003334455', 'yusuf@example.com', 'Pakistani', 1, 'Hina Ali', '03003334455'),
('Zainab Khan', '35202-9988776-4', 'P98765432', 'Female', '1995-08-17', '03004445566', 'zainab@example.com', 'Pakistani', 3, 'Adil Khan', '03004445566'),
('Khalid Mehmood', '35202-12233-5', 'P11122334', 'Male', '1988-01-30', '03005556677', 'khalid@example.com', 'Pakistani', 4, 'Saima Mehmood', '03005550000'),
('Sana Mirza', '35202-44466-6', 'P44455667', 'Female', '1992-07-12', '03006667788', 'sana@example.com', 'Pakistani', 5, 'Imran Mirza', '03006660000'),
('Bilal Aslam', '35202-78899-7', 'P77788990', 'Male', '1980-11-23', '03007778899', 'bilal@example.com', 'Pakistani', 1, 'Rabia Aslam', '03007770000'),
('Ayesha Rafiq', '35202-90001-8', 'P99900011', 'Female', '1993-03-10', '03008889900', 'ayesha@example.com', 'Pakistani', 2, 'Shahid Rafiq', '03008880000'),
('Faisal Khan', '35202-23334-9', 'P22233345', 'Male', '1975-12-01', '03009990011', 'faisal@example.com', 'Pakistani', 3, 'Noor Khan', '03009990000'),
('Zoya Siddiqui', '35202-56667-10', 'P55566678', 'Female', '1989-06-22', '03001112233', 'zoya@example.com', 'Pakistani', 4, 'Irfan Siddiqui', '03001110000'),
('Imran Sheikh', '35202-89990-11', 'P88899901', 'Male', '1983-09-14', '03002223344', 'imran@example.com', 'Pakistani', 5, 'Nadia Sheikh', '03002220000'),
('Maryam Qureshi', '35202-11231-12', 'P12312312', 'Female', '1991-05-05', '03003334455', 'maryam@example.com', 'Pakistani', 1, 'Fahad Qureshi', '03003330000'),
('Omar Rashid', '35202-45564-13', 'P45645645', 'Male', '1979-10-19', '03004445566', 'omar@example.com', 'Pakistani', 2, 'Samina Rashid', '03004440000'),
('Sadia Khan', '35202-77897-14', 'P78978978', 'Female', '1994-01-30', '03005556677', 'sadia@example.com', 'Pakistani', 3, 'Adeel Khan', '03005550000'),
('Naveed Ahmed', '35202-32213-15', 'P32132134', 'Male', '1987-07-07', '03006667788', 'naveed@example.com', 'Pakistani', 4, 'Mina Ahmed', '03006660000'),
('Hina Abbas', '35202-65546-16', 'P65465467', 'Female', '1996-12-25', '03007778899', 'hina@example.com', 'Pakistani', 5, 'Azhar Abbas', '03007770000'),
('Javed Iqbal', '35202-99879-17', 'P98798790', 'Male', '1982-03-11', '03008889900', 'javed@example.com', 'Pakistani', 1, 'Zeenat Iqbal', '03008880000'),
('Rukhsana Bibi', '35202-57913-18', 'P13579135', 'Female', '1990-08-08', '03009990011', 'rukhsana@example.com', 'Pakistani', 2, 'Anwar Bibi', '03009990000'),
('Tariq Mahmood', '35202-24246-19', 'P24682467', 'Male', '1977-04-04', '03001112233', 'tariq@example.com', 'Pakistani', 3, 'Nazia Mahmood', '03001110000'),
('Samar Abbas', '35202-36369-20', 'P36903690', 'Female', '1993-11-11', '03002223344', 'samar@example.com', 'Pakistani', 4, 'Haroon Abbas', '03002220000'),
('Rashid Latif', '35202-10147-21', 'P14701472', 'Male', '1981-05-15', '03003334455', 'rashid@example.com', 'Pakistani', 5, 'Naheed Latif', '03003330000'),
('Farah Naz', '35202-25258-22', 'P25802583', 'Female', '1995-09-09', '03004445566', 'farah@example.com', 'Pakistani', 1, 'Faisal Naz', '03004440000'),
('Asim Shah', '35202-30369-23', 'P36903694', 'Male', '1984-02-20', '03005556677', 'asim@example.com', 'Pakistani', 2, 'Samina Shah', '03005550000'),
('Nida Javed', '35202-42481-24', 'P48124815', 'Female', '1991-07-07', '03006667788', 'nida@example.com', 'Pakistani', 3, 'Javed Khan', '03006660000'),
('Hamza Malik', '35202-59592-25', 'P59235926', 'Male', '1979-10-30', '03007778899', 'hamza@example.com', 'Pakistani', 4, 'Rashida Malik', '03007770000'),
('Sadia Fatima', '35202-67603-26', 'P60376037', 'Female', '1994-12-12', '03008889900', 'sadiaf@example.com', 'Pakistani', 5, 'Aamir Fatima', '03008880000'),
('Arif Khan', '35202-71714-27', 'P71487148', 'Male', '1983-05-25', '03009990011', 'arif@example.com', 'Pakistani', 1, 'Shazia Khan', '03009990000'),
('Nazia Iqbal', '35202-82825-28', 'P82598259', 'Female', '1990-11-11', '03001112233', 'nazia@example.com', 'Pakistani', 2, 'Iqbal Khan', '03001110000'),
('Salman Ahmed', '35202-90936-29', 'P93609360', 'Male', '1978-08-08', '03002223344', 'salman@example.com', 'Pakistani', 3, 'Hina Ahmed', '03002220000'),
('Rabia Qureshi', '35202-04047-30', 'P04720471', 'Female', '1992-03-03', '03003334455', 'rabia@example.com', 'Pakistani', 4, 'Asif Qureshi', '03003330000');

-- Flights
INSERT INTO Flight (FlightNumber, Airline, DepartureDate, ArrivalDate) VALUES
('PK123', 'Pakistan Airlines', '2025-06-01', '2025-06-01'),
('SV456', 'Saudia Airlines', '2025-06-02', '2025-06-02'),
('QR789', 'Qatar Airways', '2025-06-03', '2025-06-03'),
('EK321', 'Emirates', '2025-06-04', '2025-06-04'),
('EY654', 'Etihad Airways', '2025-06-05', '2025-06-05');

-- PilgrimFlights - linking some pilgrims to flights
INSERT INTO PilgrimFlight (PilgrimID, FlightID) VALUES
(1, 1), (2, 1), (3, 2), (4, 3), (5, 4), (6, 5),
(7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 1),
(13, 2), (14, 3), (15, 4), (16, 5), (17, 1), (18, 2),
(19, 3), (20, 4), (21, 5), (22, 1), (23, 2), (24, 3),
(25, 4), (26, 5), (27, 1), (28, 2), (29, 3), (30, 4);

-- Accommodations
INSERT INTO Accommodation (Location, Type, Capacity) VALUES
('Mecca Hotel A', 'Hotel', 100),
('Mecca Hotel B', 'Hotel', 80),
('Medina Hostel A', 'Hostel', 50),
('Medina Hostel B', 'Hostel', 60),
('Tent Camp', 'Camp', 200);

-- PilgrimAccommodations
INSERT INTO PilgrimAccommodation (PilgrimID, AccommodationID) VALUES
(1, 1), (2, 1), (3, 2), (4, 2), (5, 3), (6, 3), (7, 4), (8, 4),
(9, 5), (10, 5), (11, 1), (12, 1), (13, 2), (14, 2), (15, 3), (16, 3),
(17, 4), (18, 4), (19, 5), (20, 5), (21, 1), (22, 1), (23, 2), (24, 2),
(25, 3), (26, 3), (27, 4), (28, 4), (29, 5), (30, 5);

-- Health Records
INSERT INTO HealthRecord (PilgrimID, VaccinationStatus, HealthConditions, LastCheckupDate) VALUES
(1, 'COVID-19 Vaccinated, Flu Shot', 'None', '2025-05-10'),
(2, 'COVID-19 Vaccinated', 'Asthma', '2025-05-12'),
(3, 'COVID-19 Vaccinated, Hepatitis B', 'Diabetes', '2025-05-15'),
(4, 'COVID-19 Vaccinated', 'None', '2025-05-18'),
(5, 'COVID-19 Vaccinated', 'Hypertension', '2025-05-20'),
(6, 'COVID-19 Vaccinated, Flu Shot', 'None', '2025-05-22'),
(7, 'COVID-19 Vaccinated', 'None', '2025-05-25'),
(8, 'COVID-19 Vaccinated, Hepatitis B', 'Allergy', '2025-05-28'),
(9, 'COVID-19 Vaccinated', 'Asthma', '2025-05-30'),
(10, 'COVID-19 Vaccinated', 'None', '2025-06-01'),
(11, 'COVID-19 Vaccinated', 'None', '2025-06-02'),
(12, 'COVID-19 Vaccinated, Flu Shot', 'Diabetes', '2025-06-03'),
(13, 'COVID-19 Vaccinated', 'None', '2025-06-04'),
(14, 'COVID-19 Vaccinated', 'Hypertension', '2025-06-05'),
(15, 'COVID-19 Vaccinated', 'None', '2025-06-06'),
(16, 'COVID-19 Vaccinated', 'Asthma', '2025-06-07'),
(17, 'COVID-19 Vaccinated', 'None', '2025-06-08'),
(18, 'COVID-19 Vaccinated, Hepatitis B', 'None', '2025-06-09'),
(19, 'COVID-19 Vaccinated', 'Diabetes', '2025-06-10'),
(20, 'COVID-19 Vaccinated', 'None', '2025-06-11'),
(21, 'COVID-19 Vaccinated', 'None', '2025-06-12'),
(22, 'COVID-19 Vaccinated', 'Hypertension', '2025-06-13'),
(23, 'COVID-19 Vaccinated', 'None', '2025-06-14'),
(24, 'COVID-19 Vaccinated', 'Asthma', '2025-06-15'),
(25, 'COVID-19 Vaccinated', 'None', '2025-06-16'),
(26, 'COVID-19 Vaccinated', 'None', '2025-06-17'),
(27, 'COVID-19 Vaccinated', 'Allergy', '2025-06-18'),
(28, 'COVID-19 Vaccinated', 'None', '2025-06-19'),
(29, 'COVID-19 Vaccinated', 'None', '2025-06-20'),
(30, 'COVID-19 Vaccinated', 'None', '2025-06-21');

-- Staff
INSERT INTO Staff (StaffName, Role, ContactInfo, Email, AssignedGroupID) VALUES
('Sultan Ahmed', 'Coordinator', '03001112222', 'sultan@hajj.gov.pk', 1),
('Amna Tariq', 'Medical Officer', '03002223333', 'amna@hajj.gov.pk', 2),
('Omar Farooq', 'Driver', '03003334444', 'omar@hajj.gov.pk', 3),
('Sara Khan', 'Volunteer', '03004445555', 'sara@hajj.gov.pk', 4),
('Bilal Hussain', 'Security', '03005556666', 'bilal@hajj.gov.pk', 5);

-- Buses
INSERT INTO Bus (BusNumber, Capacity, DriverName, ContactNumber) VALUES
('BUS-101', 50, 'Omar Farooq', '03003334444'),
('BUS-102', 40, 'Asif Khan', '03006667777'),
('BUS-103', 45, 'Raza Ali', '03007778888'),
('BUS-104', 50, 'Shahid Malik', '03008889999'),
('BUS-105', 60, 'Naveed Shah', '03009990000');

-- Bus Routes
INSERT INTO BusRoute (StartLocation, EndLocation, DistanceKM) VALUES
('Mecca', 'Medina', 450),
('Medina', 'Arafat', 80),
('Arafat', 'Mina', 15),
('Mina', 'Mecca', 10),
('Medina', 'Jeddah', 340);

-- Bus Assignments
INSERT INTO BusAssignment (BusID, RouteID) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5);

-- PilgrimBus Assignments
INSERT INTO PilgrimBus (PilgrimID, BusID) VALUES
(1, 1), (2, 1), (3, 2), (4, 3), (5, 4), (6, 5),
(7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 1),
(13, 2), (14, 3), (15, 4), (16, 5), (17, 1), (18, 2),
(19, 3), (20, 4), (21, 5), (22, 1), (23, 2), (24, 3),
(25, 4), (26, 5), (27, 1), (28, 2), (29, 3), (30, 4);

-- Payments
INSERT INTO Payment (PilgrimID, GroupID, PaymentDate, Amount, PaymentMethod, Status) VALUES
(1, 1, '2025-05-01', 2000.00, 'Credit Card', 'Paid'),
(2, 2, '2025-05-02', 2100.00, 'Bank Transfer', 'Paid'),
(3, 1, '2025-05-03', 1950.00, 'Cash', 'Paid'),
(4, 3, '2025-05-04', 2200.00, 'Credit Card', 'Pending'),
(5, 4, '2025-05-05', 2300.00, 'Bank Transfer', 'Paid'),
(6, 5, '2025-05-06', 2100.00, 'Cash', 'Paid'),
(7, 1, '2025-05-07', 2000.00, 'Credit Card', 'Paid'),
(8, 2, '2025-05-08', 2150.00, 'Bank Transfer', 'Paid'),
(9, 3, '2025-05-09', 2050.00, 'Cash', 'Pending'),
(10, 4, '2025-05-10', 2200.00, 'Credit Card', 'Paid'),
(11, 5, '2025-05-11', 2300.00, 'Bank Transfer', 'Paid'),
(12, 1, '2025-05-12', 2000.00, 'Cash', 'Paid'),
(13, 2, '2025-05-13', 2100.00, 'Credit Card', 'Paid'),
(14, 3, '2025-05-14', 2050.00, 'Bank Transfer', 'Paid'),
(15, 4, '2025-05-15', 2200.00, 'Cash', 'Paid'),
(16, 5, '2025-05-16', 2300.00, 'Credit Card', 'Paid'),
(17, 1, '2025-05-17', 2000.00, 'Bank Transfer', 'Paid'),
(18, 2, '2025-05-18', 2150.00, 'Cash', 'Paid'),
(19, 3, '2025-05-19', 2100.00, 'Credit Card', 'Pending'),
(20, 4, '2025-05-20', 2200.00, 'Bank Transfer', 'Paid'),
(21, 5, '2025-05-21', 2300.00, 'Cash', 'Paid'),
(22, 1, '2025-05-22', 2000.00, 'Credit Card', 'Paid'),
(23, 2, '2025-05-23', 2100.00, 'Bank Transfer', 'Paid'),
(24, 3, '2025-05-24', 2050.00, 'Cash', 'Paid'),
(25, 4, '2025-05-25', 2200.00, 'Credit Card', 'Paid'),
(26, 5, '2025-05-26', 2300.00, 'Bank Transfer', 'Paid'),
(27, 1, '2025-05-27', 2000.00, 'Cash', 'Paid'),
(28, 2, '2025-05-28', 2100.00, 'Credit Card', 'Paid'),
(29, 3, '2025-05-29', 2050.00, 'Bank Transfer', 'Paid'),
(30, 4, '2025-05-30', 2200.00, 'Cash', 'Paid');

-- Medical Camps
INSERT INTO MedicalCamp (Location, Capacity, StaffInCharge) VALUES
('Camp A', 50, 2),
('Camp B', 40, 2),
('Camp C', 60, 1);

-- Pilgrim Medical Visits
INSERT INTO PilgrimMedicalVisit (PilgrimID, CampID, VisitDate, Diagnosis, Treatment) VALUES
(1, 1, '2025-06-02', 'Heat exhaustion', 'Rest and hydration'),
(2, 1, '2025-06-03', 'Respiratory infection', 'Antibiotics prescribed'),
(3, 2, '2025-06-04', 'Minor injury', 'Bandaging'),
(4, 2, '2025-06-05', 'Hypertension', 'Medication adjustment'),
(5, 3, '2025-06-06', 'Dehydration', 'Fluids administered'),
(6, 3, '2025-06-07', 'Fatigue', 'Rest recommended');
-- Outstanding Hajj Ministry Database Project Extension
-- Queries Section

-- ------------------------
-- 10 Co-related (Correlated Subqueries) Queries
-- ------------------------

-- 1. Find pilgrims whose group leader's name starts with 'A'
SELECT FullName FROM Pilgrim P
WHERE GroupID IN (
    SELECT GroupID FROM GroupTbl G
    WHERE G.GroupLeaderName LIKE 'A%'
);

-- 2. Get pilgrims who traveled via the airline used by more than one person
SELECT FullName FROM Pilgrim
WHERE PilgrimID IN (
    SELECT PF.PilgrimID FROM PilgrimFlight PF
    WHERE FlightID IN (
        SELECT FlightID FROM PilgrimFlight
        GROUP BY FlightID
        HAVING COUNT(PilgrimID) > 1
    )
);

-- 3. Pilgrims who stayed in accommodation types with capacity > average capacity
SELECT FullName FROM Pilgrim
WHERE PilgrimID IN (
    SELECT PA.PilgrimID FROM PilgrimAccommodation PA
    WHERE PA.AccommodationID IN (
        SELECT AccommodationID FROM Accommodation
        WHERE Capacity > (SELECT AVG(Capacity) FROM Accommodation)
    )
);

-- 4. Pilgrims whose group paid more than 4000 in total
SELECT FullName FROM Pilgrim
WHERE GroupID IN (
    SELECT GroupID FROM Payment
    GROUP BY GroupID
    HAVING SUM(Amount) > 4000
);

-- 5. Get staff working with groups that have more than 1 pilgrim
SELECT StaffName FROM Staff
WHERE AssignedGroupID IN (
    SELECT GroupID FROM Pilgrim
    GROUP BY GroupID
    HAVING COUNT(*) > 1
);

-- 6. Pilgrims whose bus has capacity more than 50
SELECT FullName FROM Pilgrim
WHERE PilgrimID IN (
    SELECT PilgrimID FROM PilgrimBus PB
    WHERE BusID IN (
        SELECT BusID FROM Bus WHERE Capacity > 50
    )
);

-- 7. Groups having pilgrims who visited medical camp more than once
SELECT GroupName FROM GroupTbl
WHERE GroupID IN (
    SELECT GroupID FROM Pilgrim
    WHERE PilgrimID IN (
        SELECT PilgrimID FROM PilgrimMedicalVisit
        GROUP BY PilgrimID
        HAVING COUNT(*) > 1
    )
);

-- 8. Find pilgrims who travelled with staff handling the same group
SELECT FullName FROM Pilgrim
WHERE GroupID IN (
    SELECT AssignedGroupID FROM Staff
);

-- 9. Pilgrims staying in 'Mina' location
SELECT FullName FROM Pilgrim
WHERE PilgrimID IN (
    SELECT PilgrimID FROM PilgrimAccommodation
    WHERE AccommodationID IN (
        SELECT AccommodationID FROM Accommodation WHERE Location = 'Mina'
    )
);

-- 10. Pilgrims who paid using 'Credit Card' and have health issues
SELECT FullName FROM Pilgrim
WHERE PilgrimID IN (
    SELECT PilgrimID FROM Payment WHERE PaymentMethod = 'Credit Card'
)
AND PilgrimID IN (
    SELECT PilgrimID FROM HealthRecord WHERE HealthConditions IS NOT NULL
);

-- ------------------------
-- 10 Queries using All Types of JOINs
-- ------------------------

-- 1. INNER JOIN: List pilgrim names with their group names
SELECT P.FullName, G.GroupName
FROM Pilgrim P
INNER JOIN GroupTbl G ON P.GroupID = G.GroupID;

-- 2. LEFT JOIN: List all groups and any pilgrims (even if none)
SELECT G.GroupName, P.FullName
FROM GroupTbl G
LEFT JOIN Pilgrim P ON G.GroupID = P.GroupID;

-- 3. RIGHT JOIN: List all pilgrims and their group names (even if group missing)
SELECT P.FullName, G.GroupName
FROM Pilgrim P
RIGHT JOIN GroupTbl G ON P.GroupID = G.GroupID;

-- 4. FULL JOIN (emulated with UNION): Combine left and right joins
SELECT G.GroupName, P.FullName
FROM GroupTbl G
LEFT JOIN Pilgrim P ON G.GroupID = P.GroupID
UNION
SELECT G.GroupName, P.FullName
FROM GroupTbl G
RIGHT JOIN Pilgrim P ON G.GroupID = P.GroupID;

-- 5. Pilgrims and their assigned flight details
SELECT P.FullName, F.FlightNumber, F.Airline
FROM Pilgrim P
inner JOIN PilgrimFlight PF ON P.PilgrimID = PF.PilgrimID
inner JOIN Flight F ON PF.FlightID = F.FlightID;

-- 6. Pilgrims with accommodation type and location
SELECT P.FullName, A.Type, A.Location
FROM Pilgrim P
inner JOIN PilgrimAccommodation PA ON P.PilgrimID = PA.PilgrimID
inner JOIN Accommodation A ON PA.AccommodationID = A.AccommodationID;

-- 7. Pilgrims with bus numbers
SELECT P.FullName, B.BusNumber
FROM Pilgrim P
inner JOIN PilgrimBus PB ON P.PilgrimID = PB.PilgrimID
inner JOIN Bus B ON PB.BusID = B.BusID;

-- 8. Staff and the names of group leaders they work with
SELECT S.StaffName, G.GroupLeaderName
FROM Staff S
inner JOIN GroupTbl G ON S.AssignedGroupID = G.GroupID;

-- 9. Medical visits by pilgrims along with staff name at camp
SELECT P.FullName, M.Location, S.StaffName
FROM PilgrimMedicalVisit V
JOIN Pilgrim P ON P.PilgrimID = V.PilgrimID
inner JOIN MedicalCamp M ON V.CampID = M.CampID
inner JOIN Staff S ON M.StaffInCharge = S.StaffID;

-- 10. Payments with pilgrim and group info
SELECT P.FullName, G.GroupName, Pay.Amount, Pay.Status
FROM Payment Pay
inner JOIN Pilgrim P ON Pay.PilgrimID = P.PilgrimID
inner JOIN GroupTbl G ON Pay.GroupID = G.GroupID;

-- ------------------------
-- 5 Aggregate Function Queries
-- ------------------------

-- 1. Total payment amount collected
SELECT SUM(Amount) AS TotalAmount FROM Payment;

-- 2. Average age of pilgrims
SELECT AVG(YEAR(CURDATE()) - YEAR(DateOfBirth)) AS AvgAge FROM Pilgrim;

-- 3. Number of pilgrims per group
SELECT GroupID, COUNT(*) AS PilgrimCount FROM Pilgrim GROUP BY GroupID;

-- 4. Maximum payment received
SELECT MAX(Amount) AS MaxPayment FROM Payment;

-- 5. Count of unique flights
SELECT COUNT(DISTINCT FlightNumber) AS TotalFlights FROM Flight;

-- ------------------------
-- 5 Nested Queries
-- ------------------------

-- 1. Pilgrims in group with highest total payment
SELECT FullName FROM Pilgrim
WHERE GroupID = (
    SELECT GroupID FROM Payment
    GROUP BY GroupID
    ORDER BY SUM(Amount) DESC
    LIMIT 1
);

-- 2. Groups having max number of pilgrims
SELECT GroupName FROM GroupTbl
WHERE GroupID = (
    SELECT GroupID FROM Pilgrim
    GROUP BY GroupID
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

-- 3. Pilgrims younger than average age
SELECT FullName FROM Pilgrim
WHERE (YEAR(CURDATE()) - YEAR(DateOfBirth)) < (
    SELECT AVG(YEAR(CURDATE()) - YEAR(DateOfBirth)) FROM Pilgrim
);

-- 4. Flights that are used by all groups (intersection logic)
SELECT FlightNumber FROM Flight F
WHERE NOT EXISTS (
    SELECT * FROM GroupTbl G
    WHERE NOT EXISTS (
        SELECT * FROM Pilgrim P
        inner JOIN PilgrimFlight PF ON P.PilgrimID = PF.PilgrimID
        WHERE P.GroupID = G.GroupID AND PF.FlightID = F.FlightID
    )
);

-- 5. Pilgrims who paid the highest amount
SELECT FullName FROM Pilgrim
WHERE PilgrimID IN (
    SELECT PilgrimID FROM Payment
    WHERE Amount = (SELECT MAX(Amount) FROM Payment)
);

-- ------------------------
 

-- 1. Pilgrims who have traveled but haven’t stayed in any accommodation
SELECT P.FullName FROM Pilgrim P
WHERE P.PilgrimID IN (SELECT PilgrimID FROM PilgrimFlight)
AND P.PilgrimID NOT IN (SELECT PilgrimID FROM PilgrimAccommodation);

-- 2. Groups with average payment per pilgrim
SELECT G.GroupName, AVG(Pay.Amount) AS AvgPayment
FROM GroupTbl G
inner JOIN Payment Pay ON G.GroupID = Pay.GroupID
GROUP BY G.GroupID;

-- 3. Pilgrims who used bus AND visited medical camps
SELECT DISTINCT P.FullName FROM Pilgrim P
inner JOIN PilgrimBus PB ON P.PilgrimID = PB.PilgrimID
inner JOIN PilgrimMedicalVisit PMV ON P.PilgrimID = PMV.PilgrimID;

-- 4. Pilgrims and their flight, bus, and accommodation info in one query
SELECT P.FullName, F.FlightNumber, B.BusNumber, A.Location AS AccommodationLocation
FROM Pilgrim P
LEFT JOIN PilgrimFlight PF ON P.PilgrimID = PF.PilgrimID
LEFT JOIN Flight F ON PF.FlightID = F.FlightID
LEFT JOIN PilgrimBus PB ON P.PilgrimID = PB.PilgrimID
LEFT JOIN Bus B ON PB.BusID = B.BusID
LEFT JOIN PilgrimAccommodation PA ON P.PilgrimID = PA.PilgrimID
LEFT JOIN Accommodation A ON PA.AccommodationID = A.AccommodationID;

-- 5. Number of pilgrims per flight with airline
SELECT F.FlightNumber, F.Airline, COUNT(PF.PilgrimID) AS PilgrimCount
FROM Flight F
LEFT JOIN PilgrimFlight PF ON F.FlightID = PF.FlightID
GROUP BY F.FlightID;

-- 6. Average age of pilgrims per group
SELECT G.GroupName, AVG(YEAR(CURDATE()) - YEAR(P.DateOfBirth)) AS AvgAge
FROM GroupTbl G
inner JOIN Pilgrim P ON G.GroupID = P.GroupID
GROUP BY G.GroupID;

-- 7. Pilgrims who traveled with a flight and also made a payment using 'Cash'
SELECT DISTINCT P.FullName FROM Pilgrim P
inner JOIN PilgrimFlight PF ON P.PilgrimID = PF.PilgrimID
inner JOIN Payment Pay ON P.PilgrimID = Pay.PilgrimID
WHERE Pay.PaymentMethod = 'Cash';

-- 8. Accommodation types used by each group
SELECT G.GroupName, A.Type, COUNT(*) AS NumUsers
FROM Pilgrim P
inner JOIN GroupTbl G ON P.GroupID = G.GroupID
inner JOIN PilgrimAccommodation PA ON P.PilgrimID = PA.PilgrimID
inner JOIN Accommodation A ON PA.AccommodationID = A.AccommodationID
GROUP BY G.GroupID, A.Type;

-- 9. Staff roles assigned to multiple groups
SELECT S.Role, COUNT(DISTINCT S.AssignedGroupID) AS NumGroups
FROM Staff S
GROUP BY S.Role
HAVING COUNT(DISTINCT S.AssignedGroupID) > 1;

-- 10. Most visited medical camp
SELECT M.Location, COUNT(V.VisitID) AS NumVisits
FROM PilgrimMedicalVisit V
inner JOIN MedicalCamp M ON V.CampID = M.CampID
GROUP BY M.CampID
ORDER BY NumVisits DESC
LIMIT 1;
