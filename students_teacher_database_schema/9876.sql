-- Step 1: Create the Country table
CREATE TABLE Country (
    id SERIAL PRIMARY KEY,
    name VARCHAR(20) NOT NULL
);

-- Step 2: Create the Province table
CREATE TABLE Province (
    id SERIAL PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    country_id INT NOT NULL,
    FOREIGN KEY (country_id) REFERENCES Country(id) ON DELETE CASCADE
);

-- Step 3: Create the City table
CREATE TABLE City (
    id SERIAL PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    province_id INT NOT NULL,
    FOREIGN KEY (province_id) REFERENCES Province(id) ON DELETE CASCADE
);

-- Step 4: Create the Departments table
CREATE TABLE Departments (
    id SERIAL PRIMARY KEY, -- Ubit, law, pharpacy
    name VARCHAR(50) NOT NULL
);
ALTER 

-- Step 5: Create the Major table
CREATE TABLE Major (
    id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Departments(id) ON DELETE CASCADE
);

-- Step 6: Create the Semester table
CREATE TABLE Semester (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL  -- e.g., "Spring 2024", "Fall 2024"
    
);

-- Step 7: Create the Courses table
CREATE TABLE Courses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(20) NOT NULL UNIQUE,
    major_id INT NOT NULL,  -- Foreign key to Major table
    semester INT NOT NULL,  -- Foreign key to Semester table
    credits INT NOT NULL CHECK (credits >= 0),  -- Course credits, e.g., 3, 4
    semester_number INT Not Null,
    FOREIGN KEY (major_id) REFERENCES Major(id) ON DELETE CASCADE
);

-- Step 8: Create the Student table
CREATE TABLE Student (
    id SERIAL,
    seat_no VARCHAR(15) PRIMARY KEY,
    cnic CHAR(13) UNIQUE NOT NULL,
    first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    father_name VARCHAR(40) NOT NULL,
    dob DATE NOT NULL,
    gender VARCHAR(10) NOT NULL CHECK (gender IN ('Male', 'Female', 'Other')),  -- Gender enum
    city_id INT NOT NULL,
    province_id INT NOT NULL,
    country_id INT NOT NULL,
    major_id INT NOT NULL,  -- Foreign key to the Major table
    program_type VARCHAR(10) NOT NULL CHECK (program_type IN ('BS', 'BE', 'MS', 'PhD')),  -- Program type options
    program VARCHAR(10) NOT NULL CHECK (program IN ('Morning', 'Evening')),  -- Program options
    semester_id INT,
    enrollment_year INT,  -- Enrollment year
    graduation_year INT,  -- Graduation year
    gpa DECIMAL(3, 2),  -- GPA (up to two decimal places)
    status VARCHAR(10) NOT NULL DEFAULT 'Active' CHECK (status IN  ('Active', 'Graduated', 'Dropped Out')),  -- Status options
    guardian_name VARCHAR(100),  -- Guardian name
    guardian_phone VARCHAR(15),  -- Guardian phone
    phone_number VARCHAR(15) NOT NULL,
    email VARCHAR(40) UNIQUE NOT NULL,
    address_1 VARCHAR(100) NOT NULL,
    address_2 VARCHAR(100),
    postal_code VARCHAR(5) NOT NULL,
    FOREIGN KEY (city_id) REFERENCES City(id) ON DELETE CASCADE,
    FOREIGN KEY (province_id) REFERENCES Province(id) ON DELETE CASCADE,
    FOREIGN KEY (country_id) REFERENCES Country(id) ON DELETE CASCADE,
    FOREIGN KEY (major_id) REFERENCES Major(id) ON DELETE CASCADE,
    FOREIGN KEY (major_id) REFERENCES Major(id) ON DELETE CASCADE,
    FOREIGN KEY (semester_id) REFERENCES Semester(id) ON DELETE CASCADE

);

DROP TABLE Student;
DROP TABLE Courses;
DROP TABLE Semester;
DROP TABLE Major;
DROP TABLE Departments;
DROP TABLE City;
DROP TABLE Province;
DROP TABLE Country;


INSERT INTO Country (name) VALUES ('Pakistan');
-- Provinces for Pakistan (assuming the ID for Pakistan is auto-generated as 1)
-- You can check the actual ID for Pakistan using `SELECT * FROM Country;` and replace 1 if needed

INSERT INTO Province (name, country_id) VALUES ('Punjab', 1);
INSERT INTO Province (name, country_id) VALUES ('Sindh', 1);
INSERT INTO Province (name, country_id) VALUES ('Khyber Pakhtunkhwa', 1);
INSERT INTO Province (name, country_id) VALUES ('Balochistan', 1);
INSERT INTO Province (name, country_id) VALUES ('Gilgit-Baltistan', 1);
INSERT INTO Province (name, country_id) VALUES ('Islamabad', 1);


-- Cities for each province in Pakistan
-- Ensure the province IDs correspond correctly by checking `SELECT * FROM Province;`

-- Cities in Punjab (province_id = 1)
INSERT INTO City (name, province_id) VALUES ('Lahore', 1);
INSERT INTO City (name, province_id) VALUES ('Faisalabad', 1);
INSERT INTO City (name, province_id) VALUES ('Rawalpindi', 1);
INSERT INTO City (name, province_id) VALUES ('Multan', 1);
INSERT INTO City (name, province_id) VALUES ('Gujranwala', 1);

-- Cities in Sindh (province_id = 2)
INSERT INTO City (name, province_id) VALUES ('Karachi', 2);
INSERT INTO City (name, province_id) VALUES ('Hyderabad', 2);
INSERT INTO City (name, province_id) VALUES ('Sukkur', 2);
INSERT INTO City (name, province_id) VALUES ('Larkana', 2);
INSERT INTO City (name, province_id) VALUES ('Mirpur Khas', 2);

-- Cities in Khyber Pakhtunkhwa (province_id = 3)
INSERT INTO City (name, province_id) VALUES ('Peshawar', 3);
INSERT INTO City (name, province_id) VALUES ('Mardan', 3);
INSERT INTO City (name, province_id) VALUES ('Abbottabad', 3);
INSERT INTO City (name, province_id) VALUES ('Swat', 3);
INSERT INTO City (name, province_id) VALUES ('Dera Ismail Khan', 3);

-- Cities in Balochistan (province_id = 4)
INSERT INTO City (name, province_id) VALUES ('Quetta', 4);
INSERT INTO City (name, province_id) VALUES ('Gwadar', 4);
INSERT INTO City (name, province_id) VALUES ('Turbat', 4);
INSERT INTO City (name, province_id) VALUES ('Sibi', 4);
INSERT INTO City (name, province_id) VALUES ('Khuzdar', 4);

-- Cities in Gilgit-Baltistan (province_id = 5)
INSERT INTO City (name, province_id) VALUES ('Gilgit', 5);
INSERT INTO City (name, province_id) VALUES ('Skardu', 5);
INSERT INTO City (name, province_id) VALUES ('Hunza', 5);

-- Cities in Islamabad Capital Territory (province_id = 6)
INSERT INTO City (name, province_id) VALUES ('Islamabad', 6);


-- Inserting sample departments
INSERT INTO Departments (name) VALUES ('UBIT'); 
INSERT INTO Departments (name) VALUES ('Law');
INSERT INTO Departments (name) VALUES ('Pharmacy');

-- Inserting sample majors (assuming department IDs are 1, 2, and 3 respectively)
INSERT INTO Major (name, department_id) VALUES ('Computer Science', 1);
INSERT INTO Major (name, department_id) VALUES ('Software Engineering', 1);
INSERT INTO Major (name, department_id) VALUES ('Artificial Intelligence', 1);
INSERT INTO Major (name, department_id) VALUES ('Legal Studies', 2);
INSERT INTO Major (name, department_id) VALUES ('Pharmaceutical Sciences', 3);

-- Inserting sample semesters
INSERT INTO Semester (name) VALUES ('Spring 2024');
INSERT INTO Semester (name) VALUES ('Fall 2024');
INSERT INTO Semester (name) VALUES ('Spring 2025');
INSERT INTO Semester (name) VALUES ('Fall 2025');


-- Inserting updated sample courses

-- Inserting sample courses

INSERT INTO Courses (name, code, major_id, semester, credits, semester_number) VALUES 
-- Courses for Computer Science
('Introduction to Programming', 'CS101', 1, 1, 3, 1),
('Data Structures', 'CS102', 1, 1, 3, 1),
('Algorithms', 'CS201', 1, 2, 3, 2),
('Operating Systems', 'CS202', 1, 2, 3, 2),

-- Courses for Software Engineering
('Software Engineering Principles', 'SE101', 2, 1, 3, 1),
('Web Development', 'SE102', 2, 1, 3, 1),
('Mobile Application Development', 'SE201', 2, 2, 3, 2),
('Software Project Management', 'SE202', 2, 2, 3, 2),

-- Courses for Artificial Intelligence
('Introduction to Artificial Intelligence', 'AI101', 3, 1, 3, 1),
('Machine Learning', 'AI102', 3, 1, 3, 1),
('Natural Language Processing', 'AI201', 3, 2, 3, 2),
('Computer Vision', 'AI202', 3, 2, 3, 2),

-- Courses for Legal Studies
('Legal Writing', 'LW101', 4, 1, 3, 1),
('Constitutional Law', 'LW102', 4, 1, 3, 1),
('Contract Law', 'LW201', 4, 2, 3, 2),
('Criminal Law', 'LW202', 4, 2, 3, 2),

-- Courses for Pharmaceutical Sciences
('Pharmacology', 'PH101', 5, 1, 3, 1),
('Pharmaceutical Chemistry', 'PH102', 5, 1, 3, 1),
('Clinical Pharmacy', 'PH201', 5, 2, 3, 2),
('Pharmacy Practice', 'PH202', 5, 2, 3, 2);


-- Inserting sample student data
INSERT INTO Student (
    seat_no, cnic, first_name, last_name, father_name, dob, gender,
    city_id, province_id, country_id, major_id, program_type, program,
    semester_id, enrollment_year, graduation_year, gpa, status,
    guardian_name, guardian_phone, phone_number, email, address_1,
    address_2, postal_code
) VALUES 
('S001', '1234567890123', 'Junaid', 'Khan', 'Farhan Khan', '2000-01-01', 'Male', 1, 1, 1, 1, 'BS', 'Morning', 1, 2019, 2023, 3.00, 'Active', 'Mariam Khan', '03001234567', '03123456789', 'ali.khan@example.com', '123 Street Name', NULL, '54000'),
('S002', '2234567890123', 'Sara', 'Ahmed', 'Imran Ahmed', '1999-02-02', 'Female', 2, 1, 1, 2, 'BS', 'Evening', 1, 2020, 2024, 3.20, 'Active', 'Nadia Ahmed', '03009876543', '03234567890', 'sara.ahmed@example.com', '456 Avenue Name', NULL, '54001'),
('S003', '3234567890123', 'Hassan', 'Raza', 'Bilal Raza', '2001-03-03', 'Male', 3, 1, 1, 3, 'MS', 'Morning', 1, 2021, 2023, 3.50, 'Active', 'Fatima Raza', '03123456789', '03345678901', 'hassan.raza@example.com', '789 Road Name', 'Apartment 2', '54002'),
('S004', '4234567890123', 'Ayesha', 'Iqbal', 'Jamil Iqbal', '2000-04-04', 'Female', 4, 2, 1, 1, 'BS', 'Morning', 2, 2019, 2023, 3.40, 'Active', 'Sadia Iqbal', '03012345678', '03456789012', 'ayesha.iqbal@example.com', '321 Boulevard', NULL, '54003'),
('S005', '5234567890123', 'Zain', 'Ali', 'Saif Ali', '2002-05-05', 'Male', 5, 3, 1, 2, 'BS', 'Evening', 2, 2020, 2024, 2.80, 'Active', 'Aisha Ali', '03098765432', '03567890123', 'zain.ali@example.com', '654 Circle', NULL, '54004'),
('S006', '6234567890123', 'Fatima', 'Bashir', 'Faisal Bashir', '1998-06-06', 'Female', 1, 1, 1, 3, 'PhD', 'Morning', 2, 2017, 2021, 3.70, 'Active', 'Rukhsana Bashir', '03023456789', '03678901234', 'fatima.bashir@example.com', '987 Park Lane', NULL, '54005'),
('S007', '7234567890123', 'Omar', 'Khan', 'Shahid Khan', '1999-07-07', 'Male', 2, 1, 1, 1, 'BS', 'Evening', 3, 2020, 2024, 2.90, 'Active', 'Nazia Khan', '03034567890', '03789012345', 'omar.khan@example.com', '345 Maple Street', 'Unit 4', '54006'),
('S008', '8234567890123', 'Amina', 'Sadiq', 'Naeem Sadiq', '2001-08-08', 'Female', 3, 1, 1, 2, 'MS', 'Morning', 3, 2021, 2023, 3.60, 'Active', 'Zeenat Sadiq', '03045678901', '03890123456', 'amina.sadiq@example.com', '258 Elm Street', NULL, '54007'),
('S009', '9234567890123', 'Bilal', 'Zaman', 'Irfan Zaman', '2000-09-09', 'Male', 4, 1, 1, 3, 'BS', 'Evening', 4, 2021, 2025, 3.10, 'Active', 'Shabnam Zaman', '03056789012', '03901234567', 'bilal.zaman@example.com', '159 Pine Road', NULL, '54008'),
('S010', '1023456789012', 'Tariq', 'Mehboob', 'Gulzar Mehboob', '1997-10-10', 'Male', 1, 1, 1, 1, 'PhD', 'Morning', 4, 2016, 2021, 3.80, 'Active', 'Nida Mehboob', '03067890123', '04012345678', 'tariq.mehboob@example.com', '753 Ocean Avenue', NULL, '54009'),
('S011', '2023456789012', 'Rabia', 'Nasir', 'Usman Nasir', '2002-11-11', 'Female', 2, 1, 1, 2, 'BS', 'Evening', 1, 2020, 2024, 3.30, 'Active', 'Afreen Nasir', '03078901234', '04123456789', 'rabia.nasir@example.com', '864 River Street', NULL, '54010'),
('S012', '3023456789012', 'Sami', 'Farooq', 'Waqas Farooq', '1998-12-12', 'Male', 3, 1, 1, 3, 'MS', 'Morning', 2, 2021, 2023, 3.50, 'Active', 'Sameera Farooq', '03189012345', '04234567890', 'sami.farooq@example.com', '975 Hilltop Avenue', NULL, '54011'),
('S013', '4023456789012', 'Hina', 'Yasin', 'Raza Yasin', '2000-01-15', 'Female', 4, 1, 1, 1, 'BS', 'Evening', 3, 2019, 2023, 2.70, 'Active', 'Nazia Yasin', '03212345678', '04345678901', 'hina.yasin@example.com', '666 Sunset Boulevard', NULL, '54012'),
('S014', '5023456789012', 'Asad', 'Khan', 'Faraz Khan', '1999-02-14', 'Male', 1, 1, 1, 2, 'BS', 'Morning', 1, 2020, 2024, 3.40, 'Active', 'Nargis Khan', '03223456789', '04456789012', 'asad.khan@example.com', '111 Valley Road', NULL, '54013'),
('S015', '6023456789012', 'Nida', 'Zafar', 'Khalid Zafar', '2001-03-13', 'Female', 2, 1, 1, 3, 'MS', 'Evening', 2, 2021, 2023, 3.60, 'Active', 'Shabana Zafar', '03334567890', '04567890123', 'nida.zafar@example.com', '222 Green Way', NULL, '54014'),
('S016', '7023456789012', 'Salman', 'Amin', 'Razi Amin', '1998-04-12', 'Male', 3, 1, 1, 1, 'PhD', 'Morning', 2, 2017, 2021, 3.80, 'Active', 'Rukhsar Amin', '03445678901', '04678901234', 'salman.amin@example.com', '333 Coral Drive', NULL, '54015'),
('S017', '8023456789012', 'Nazia', 'Shahid', 'Kamran Shahid', '2000-05-11', 'Female', 4, 1, 1, 2, 'BS', 'Evening', 1, 2019, 2023, 3.00, 'Active', 'Nadia Shahid', '03556789012', '04789012345', 'nazia.shahid@example.com', '444 Ridge Lane', NULL, '54016'),
('S018', '9023456789012', 'Farhan', 'Anwar', 'Naeem Anwar', '1999-06-10', 'Male', 1, 1, 1, 3, 'MS', 'Morning', 1, 2021, 2023, 3.10, 'Active', 'Sadiqa Anwar', '03667890123', '04890123456', 'farhan.anwar@example.com', '555 Harbor Road', NULL, '54017'),
('S019', '1024567890123', 'Mahira', 'Javed', 'Tariq Javed', '1997-07-09', 'Female', 2, 1, 1, 1, 'BS', 'Evening', 2, 2020, 2024, 3.40, 'Active', 'Shabnam Javed', '03778901234', '04901234567', 'mahira.javed@example.com', '666 Lighthouse Lane', NULL, '54018'),
('S020', '2024567890123', 'Osman', 'Yousuf', 'Yousuf Yousuf', '2001-08-08', 'Male', 3, 1, 1, 2, 'PhD', 'Morning', 3, 2018, 2022, 3.70, 'Active', 'Zeenat Yousuf', '03889012345', '05012345678', 'osman.yousuf@example.com', '777 Shoreline Drive', NULL, '54019'),
('S021', '3024567890123', 'Nafisa', 'Rizvi', 'Khalid Rizvi', '1998-09-07', 'Female', 4, 1, 1, 3, 'BS', 'Evening', 1, 2019, 2023, 3.50, 'Active', 'Shazma Rizvi', '03990123456', '05123456789', 'nafisa.rizvi@example.com', '888 Sea View', NULL, '54020'),
('S022', '4024567890123', 'Junaid', 'Asif', 'Asif Junaid', '2000-10-06', 'Male', 1, 1, 1, 1, 'MS', 'Morning', 2, 2021, 2023, 2.90, 'Active', 'Zeenat Asif', '03001234567', '05234567890', 'junaid.asif@example.com', '999 Mountain Road', NULL, '54021'),
('S023', '5024567890123', 'Zara', 'Khan', 'Gul Khan', '1999-11-05', 'Female', 2, 1, 1, 2, 'BS', 'Evening', 3, 2020, 2024, 3.60, 'Active', 'Anam Ali', '03112345678', '05345678901', 'zara.ali@example.com', '1000 Forest Lane', NULL, '54022'),
('S024', '6024567890123', 'Usama', 'Khan', 'Farhan Khan', '2001-12-04', 'Male', 3, 1, 1, 3, 'MS', 'Morning', 2, 2021, 2023, 3.80, 'Active', 'Shama Khan', '03223456789', '05456789012', 'usama.khan@example.com', '1100 Desert Drive', NULL, '54023'),
('S025', '7024567890123', 'Huda', 'Qureshi', 'Zain Qureshi', '1998-01-03', 'Female', 4, 1, 1, 1, 'PhD', 'Evening', 1, 2017, 2021, 3.50, 'Active', 'Mariam Qureshi', '03334567890', '05567890123', 'huda.qureshi@example.com', '1200 Beach Road', NULL, '54024'),
('S026', '8024567890123', 'Ayaan', 'Shah', 'Khan Shah', '2002-02-02', 'Male', 1, 1, 1, 2, 'BS', 'Morning', 2, 2020, 2024, 3.00, 'Active', 'Ayesha Shah', '03445678901', '05678901234', 'ayaan.shah@example.com', '1300 Riverbank Lane', NULL, '54025'),
('S027', '9024567890123', 'Kiran', 'Latif', 'Rizwan Latif', '1999-03-01', 'Female', 2, 1, 1, 3, 'MS', 'Evening', 3, 2021, 2023, 3.40, 'Active', 'Sadia Latif', '03556789012', '05789012345', 'kiran.latif@example.com', '1400 Valley View', NULL, '54026'),
('S028', '1025678901234', 'Rehan', 'Hameed', 'Hameed Rehan', '2000-04-30', 'Male', 3, 1, 1, 1, 'BS', 'Morning', 1, 2019, 2023, 2.70, 'Active', 'Razia Hameed', '03667890123', '05890123456', 'rehan.hameed@example.com', '1500 Mountain Top', NULL, '54027'),
('S029', '2025678901234', 'Nashmia', 'Saleem', 'Aamir Saleem', '1998-05-29', 'Female', 4, 1, 1, 2, 'MS', 'Evening', 2, 2020, 2024, 3.10, 'Active', 'Asma Saleem', '03778901234', '05901234567', 'nashmia.saleem@example.com', '1600 Crescent Avenue', NULL, '54028'),
('S030', '3025678901234', 'Zeeshan', 'Khalid', 'Khalid Khan', '2001-06-28', 'Male', 1, 1, 1, 3, 'PhD', 'Morning', 3, 2018, 2022, 3.90, 'Active', 'Shahnaz Khalid', '03889012345', '06012345678', 'zeeshan.khalid@example.com', '1700 Hilltop Road', NULL, '54029'),
('S031', '5025678901234', 'Fahim', 'Farid', 'Farid Farooq', '1997-07-25', 'Male', 1, 1, 1, 1, 'BS', 'Evening', 1, 2020, 2024, 3.20, 'Active', 'Zeenat Farid', '03901234567', '06123456789', 'fahim.farid@example.com', '1800 Coastal Road', NULL, '54030'),
('S032', '6025678901234', 'Hina', 'Bashir', 'Bashir Iqbal', '1998-08-20', 'Female', 2, 1, 1, 2, 'MS', 'Morning', 2, 2021, 2023, 3.30, 'Active', 'Nadia Bashir', '03012345678', '06234567890', 'hina.bashir@example.com', '1900 Greenfield', NULL, '54031'),
('S033', '7025678901234', 'Owais', 'Javed', 'Javed Owais', '2001-09-10', 'Male', 3, 1, 1, 3, 'PhD', 'Evening', 3, 2018, 2022, 3.80, 'Active', 'Shireen Javed', '03123456789', '06345678901', 'owais.javed@example.com', '2000 Maple Lane', NULL, '54032'),
('S034', '8025678901234', 'Aisha', 'Fazal', 'Fazal Aisha', '1999-10-05', 'Female', 4, 1, 1, 1, 'BS', 'Morning', 1, 2019, 2023, 3.40, 'Active', 'Sadaf Fazal', '03234567890', '06456789012', 'aisha.fazal@example.com', '2100 Hillview', NULL, '54033'),
('S035', '9025678901234', 'Haseeb', 'Saeed', 'Saeed Haseeb', '2000-11-15', 'Male', 1, 1, 1, 2, 'MS', 'Evening', 2, 2020, 2024, 3.50, 'Active', 'Samina Saeed', '03345678901', '06567890123', 'haseeb.saeed@example.com', '2200 Sunset Drive', NULL, '54034'),
('S036', '1026789012345', 'Nida', 'Khalid', 'Khalid Nida', '1998-12-30', 'Female', 2, 1, 1, 3, 'PhD', 'Morning', 3, 2021, 2023, 3.70, 'Active', 'Zeenat Khalid', '03456789012', '06678901234', 'nida.khalid@example.com', '2300 Rosewood Avenue', NULL, '54035'),
('S037', '2026789012345', 'Ali', 'Rehman', 'Rehman Ali', '2001-01-14', 'Male', 3, 1, 1, 1, 'BS', 'Evening', 1, 2019, 2023, 3.10, 'Active', 'Rabia Rehman', '03567890123', '06789012345', 'ali.rehman@example.com', '2400 Oceanview', NULL, '54036'),
('S038', '3026789012345', 'Ayesha', 'Yasmin', 'Yasmin Ayesha', '2000-02-28', 'Female', 4, 1, 1, 2, 'MS', 'Morning', 2, 2020, 2024, 3.60, 'Active', 'Nazia Yasmin', '03678901234', '06890123456', 'ayesha.yasmin@example.com', '2500 Cedar Lane', NULL, '54037'),
('S039', '4026789012345', 'Sajid', 'Faraz', 'Faraz Sajid', '1999-03-10', 'Male', 1, 1, 1, 3, 'PhD', 'Evening', 3, 2018, 2022, 3.90, 'Active', 'Sameera Faraz', '03789012345', '06901234567', 'sajid.faraz@example.com', '2600 Birch Road', NULL, '54038'),
('S040', '5026789012345', 'Hira', 'Mehboob', 'Mehboob Hira', '1998-04-20', 'Female', 2, 1, 1, 1, 'BS', 'Morning', 1, 2019, 2023, 3.20, 'Active', 'Shahnaz Mehboob', '03890123456', '07012345678', 'hira.mehboob@example.com', '2700 Pine Valley', NULL, '54039');


DROP type user_status_enum


INSERT INTO "public"."request_logs"("id", "trace_id", "is_success", "ai_org") VALUES(1, 'trace#`', TRUE, '2') RETURNING "id", "trace_id", "is_success", "ai_org", "ai_model", "request_url", "request_method", "response_status_code", "response_time", "openai_processing_time", "cache_status", "cache_type", "stream_mode", "retry_success_count", "mode", "req_units", "res_units", "total_units", "cost", "cost_currency", "user_id", "org_id", "prompt", "response", "user_keys", "task", "base_cost", "additional_charge", "fee", "is_router", "created_at", "updated_at", "model_name";





INSERT INTO request_logs (
    trace_id, is_success, ai_org, ai_model, request_url, request_method, 
    response_status_code, response_time, openai_processing_time, cache_status, 
    cache_type, stream_mode, retry_success_count, mode, req_units, res_units, 
    total_units, cost, cost_currency, user_id, org_id, prompt, response, 
    user_keys, task, base_cost, additional_charge, fee, is_router, 
    created_at, updated_at, model_name
) 
VALUES 
    ('trace_1', true, 'AI Org 1', 'Model 1', '/api/test', 'POST', 
    200, 1.2, 0.5, 'HIT', 'InMemory', true, 0, 'test_mode', 10, 5, 
    15, 0.5, 'USD', 2, 2, 'Prompt 1', 'Response 1', '{"key": "value"}', 'Task 1', 0.1, 0.1, 0.1, true, now(), now(), 'GPT-3'),
    
    ('trace_2', false, 'AI Org 1', 'Model 1', '/api/test', 'POST', 
    500, 2.3, 0.8, 'MISS', 'Disk', false, 1, 'test_mode', 20, 10, 
    30, 1.0, 'USD', 2, 2, 'Prompt 2', 'Response 2', '{"key": "value2"}', 'Task 2', 0.2, 0.2, 0.2, false, now(), now(), 'GPT-3'),
    
    ('trace_3', true, 'AI Org 1', 'Model 1', '/api/test', 'GET', 
    200, 1.5, 0.4, 'HIT', 'InMemory', true, 0, 'test_mode', 15, 7, 
    22, 0.75, 'USD', 2, 2, 'Prompt 3', 'Response 3', '{"key": "value3"}', 'Task 3', 0.3, 0.3, 0.3, true, now(), now(), 'GPT-3'),
    
    ('trace_4', true, 'AI Org 1', 'Model 2', '/api/test', 'PUT', 
    201, 1.8, 0.6, 'MISS', 'Disk', false, 2, 'test_mode', 25, 12, 
    37, 1.25, 'USD', 2, 2, 'Prompt 4', 'Response 4', '{"key": "value4"}', 'Task 4', 0.4, 0.4, 0.4, true, now(), now(), 'GPT-3'),
    
    ('trace_5', false, 'AI Org 1', 'Model 1', '/api/test', 'DELETE', 
    404, 2.0, 0.7, 'HIT', 'InMemory', false, 3, 'test_mode', 30, 15, 
    45, 1.5, 'USD', 2, 2, 'Prompt 5', 'Response 5', '{"key": "value5"}', 'Task 5', 0.5, 0.5, 0.5, false, now(), now(), 'GPT-4');



DROP TYPE user_status_enum;
DROP TYPE auth_provider_enum;
DROP TYPE user_role_enum;



INSERT INTO evaluations (eval_id, org_id, eval_name, row_count, token_count, created_at, created_by, models, providers, score_fact, score_bench, score_sim, score_sent, score_json, score_crit, score_prompt, status) VALUES
(1, 1, 'Evaluation 1', 100, 500, now(), 1, '{"model_1": "value1"}', '{"provider_1": "value1"}', 0.5, 0.7, 0.6, 0.4, 0.8, 0.9, 0.7, 'completed'),
(2, 1, 'Evaluation 2', 150, 600, now(), 2, '{"model_2": "value2"}', '{"provider_2": "value2"}', 0.6, 0.8, 0.7, 0.5, 0.9, 0.85, 0.75, 'in progress'),
(3, 2, 'Evaluation 3', 200, 700, now(), 1, '{"model_3": "value3"}', '{"provider_3": "value3"}', 0.4, 0.6, 0.5, 0.3, 0.7, 0.8, 0.65, 'completed'),
(4, 2, 'Evaluation 4', 120, 550, now(), 2, '{"model_4": "value4"}', '{"provider_4": "value4"}', 0.7, 0.9, 0.8, 0.6, 0.95, 0.9, 0.85, 'completed'),
(5, 1, 'Evaluation 5', 180, 650, now(), 1, '{"model_5": "value5"}', '{"provider_5": "value5"}', 0.5, 0.7, 0.6, 0.4, 0.8, 0.9, 0.7, 'pending'),
(6, 1, 'Evaluation 6', 130, 600, now(), 2, '{"model_6": "value6"}', '{"provider_6": "value6"}', 0.6, 0.8, 0.7, 0.5, 0.9, 0.85, 0.75, 'in progress'),
(7, 2, 'Evaluation 7', 220, 750, now(), 1, '{"model_7": "value7"}', '{"provider_7": "value7"}', 0.4, 0.6, 0.5, 0.3, 0.7, 0.8, 0.65, 'completed'),
(8, 2, 'Evaluation 8', 160, 700, now(), 2, '{"model_8": "value8"}', '{"provider_8": "value8"}', 0.7, 0.9, 0.8, 0.6, 0.95, 0.9, 0.85, 'completed'),
(9, 1, 'Evaluation 9', 140, 680, now(), 1, '{"model_9": "value9"}', '{"provider_9": "value9"}', 0.5, 0.7, 0.6, 0.4, 0.8, 0.9, 0.7, 'pending'),
(10, 1, 'Evaluation 10', 175, 625, now(), 2, '{"model_10": "value10"}', '{"provider_10": "value10"}', 0.6, 0.8, 0.7, 0.5, 0.9, 0.85, 0.75, 'in progress');



INSERT INTO routers (model, provider, type, routable, general_1, general_2, reasoning, coding_1, coding_2, math_1, math_2, orgid, quality, speed, cost, created_by) VALUES
('RouterModel1', 'ProviderA', 'TypeX', 'Yes', 'General Info 1A', 'General Info 1B', 'Reasoning 1', 'Coding 1A', 'Coding 1B', 'Math 1A', 'Math 1B', 1, 4.5, 100.0, 200.00, 1),
('RouterModel2', 'ProviderB', 'TypeY', 'Yes', 'General Info 2A', 'General Info 2B', 'Reasoning 2', 'Coding 2A', 'Coding 2B', 'Math 2A', 'Math 2B', 1, 3.5, 200.0, 150.00, 2),
('RouterModel3', 'ProviderC', 'TypeZ', 'No', 'General Info 3A', 'General Info 3B', 'Reasoning 3', 'Coding 3A', 'Coding 3B', 'Math 3A', 'Math 3B', 1, 5.0, 150.0, 300.00, 1),
('RouterModel4', 'ProviderA', 'TypeX', 'Yes', 'General Info 4A', 'General Info 4B', 'Reasoning 4', 'Coding 4A', 'Coding 4B', 'Math 4A', 'Math 4B', 1, 4.8, 90.0, 220.00, 2),
('RouterModel5', 'ProviderB', 'TypeY', 'Yes', 'General Info 5A', 'General Info 5B', 'Reasoning 5', 'Coding 5A', 'Coding 5B', 'Math 5A', 'Math 5B', 1, 3.8, 110.0, 180.00, 1),
('RouterModel6', 'ProviderC', 'TypeZ', 'No', 'General Info 6A', 'General Info 6B', 'Reasoning 6', 'Coding 6A', 'Coding 6B', 'Math 6A', 'Math 6B', 1, 4.2, 120.0, 250.00, 2),
('RouterModel7', 'ProviderA', 'TypeX', 'Yes', 'General Info 7A', 'General Info 7B', 'Reasoning 7', 'Coding 7A', 'Coding 7B', 'Math 7A', 'Math 7B', 1, 4.7, 95.0, 210.00, 1),
('RouterModel8', 'ProviderB', 'TypeY', 'Yes', 'General Info 8A', 'General Info 8B', 'Reasoning 8', 'Coding 8A', 'Coding 8B', 'Math 8A', 'Math 8B', 1, 4.0, 115.0, 190.00, 2),
('RouterModel9', 'ProviderC', 'TypeZ', 'No', 'General Info 9A', 'General Info 9B', 'Reasoning 9', 'Coding 9A', 'Coding 9B', 'Math 9A', 'Math 9B', 1, 4.3, 125.0, 260.00, 1),
('RouterModel10', 'ProviderA', 'TypeX', 'Yes', 'General Info 10A', 'General Info 10B', 'Reasoning 10', 'Coding 10A', 'Coding 10B', 'Math 10A', 'Math 10B', 1, 3.9, 130.0, 170.00, 2);
