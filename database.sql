CREATE TABLE Profile (
    studentID VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    programme VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    hobbies VARCHAR(255) NOT NULL,
    introduction VARCHAR(500) NOT NULL
);

INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) VALUES
('202517823', 'Harith Mirza Bin Madradzi', 'CS240', 'harithmirza2004@gmail.com', 'playing video games', 'I am the first of four children in my family.');
