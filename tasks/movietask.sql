
CREATE DATABASE movie;
USE movie;


CREATE TABLE Casting (
    id INT AUTO_INCREMENT PRIMARY KEY,
    actor_name VARCHAR(100),
    role_name VARCHAR(100),
    movie_name VARCHAR(100)
);


INSERT INTO Casting (actor_name, role_name, movie_name) VALUES
('Vijay', 'Hero', 'Leo'),
('Suriya', 'Scientist', '24'),
('Ajith', 'Agent', 'Vivegam'),
('Kamal', 'Detective', 'Vikram'),
('Dhanush', 'Student', 'Raghuvaran BTech'),
('Rajini', 'Leader', 'Jailer'),
('Vikram', 'Cop', 'Saamy'),
('Karthi', 'Soldier', 'Kaithi'),
('Jayam Ravi', 'Archaeologist', 'Thani Oruvan'),
('Simbu', 'DJ', 'Maanadu');


CREATE TABLE Materials (
    id INT AUTO_INCREMENT PRIMARY KEY,
    material_name VARCHAR(100),
    quantity INT
);


CREATE TABLE Salary (
    id INT AUTO_INCREMENT PRIMARY KEY,
    staff_name VARCHAR(100),
    amount INT
);


CREATE TABLE Maintenance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    equipment VARCHAR(100),
    cost INT
);


CREATE TABLE Technicians (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tech_name VARCHAR(100),
    skill VARCHAR(100)
);


CREATE TABLE StaffAttendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    casting_id INT,
    staff_name VARCHAR(100),
    attendance_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (casting_id) REFERENCES Casting(id)
);


INSERT INTO StaffAttendance (casting_id, staff_name, attendance_date, status) VALUES
(1, 'Kumar', '2025-11-01', 'Present'),
(2, 'Ravi', '2025-11-01', 'Absent'),
(3, 'Selva', '2025-11-01', 'Present'),
(4, 'Arun', '2025-11-01', 'Present'),
(5, 'Bala', '2025-11-01', 'Absent'),
(6, 'Gopi', '2025-11-01', 'Present'),
(7, 'Sathish', '2025-11-01', 'Present'),
(8, 'Muthu', '2025-11-01', 'Absent'),
(9, 'Karthik', '2025-11-01', 'Present'),
(10, 'Prakash', '2025-11-01', 'Present');
