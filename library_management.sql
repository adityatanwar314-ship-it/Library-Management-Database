CREATE DATABASE LibraryManagement;

USE LibraryManagement;

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    total_copies INT,
    available_copies INT
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    join_date DATE
);

CREATE TABLE Issued_Books (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    issue_date DATE,
    due_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

INSERT INTO Books
(title, author, category, total_copies, available_copies)
VALUES
('Database System Concepts','Abraham Silberschatz','Database',10,7),
('Python Crash Course','Eric Matthes','Programming',12,8),
('The Psychology of Money','Morgan Housel','Finance',15,10),
('Wings of Fire','A.P.J. Abdul Kalam','Biography',8,5),
('The Alchemist','Paulo Coelho','Fiction',10,6);

INSERT INTO Members
(full_name,email,phone,join_date)
VALUES
('Rahul Sharma','rahul@gmail.com','9876543210','2025-01-10'),
('Priya Verma','priya@gmail.com','9876543211','2025-02-12'),
('Aman Gupta','aman@gmail.com','9876543212','2025-03-15');

INSERT INTO Issued_Books
(book_id,member_id,issue_date,due_date,return_date)
VALUES
(1,1,'2025-05-01','2025-05-15',NULL),
(2,2,'2025-05-03','2025-05-17','2025-05-10'),
(3,3,'2025-05-05','2025-05-20',NULL);

SELECT * FROM Books;

SELECT * FROM Members;

SELECT
b.title,
m.full_name,
i.issue_date,
i.due_date
FROM Issued_Books i
JOIN Books b ON i.book_id = b.book_id
JOIN Members m ON i.member_id = m.member_id;

SELECT
category,
COUNT(*) AS total_books
FROM Books
GROUP BY category;

CREATE VIEW AvailableBooks AS
SELECT title, available_copies
FROM Books;