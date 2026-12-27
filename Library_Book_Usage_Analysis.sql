
CREATE DATABASE library_book_analysis;
USE library_book_analysis;

CREATE TABLE Author (
    Author_Id INT PRIMARY KEY,
    Author_Name VARCHAR(100),
    Country VARCHAR(50)
);

CREATE TABLE Book (
    Book_Id INT PRIMARY KEY,
    Book_Name VARCHAR(100),
    Author_Id INT,
    Category VARCHAR(50),
    Available_Copies INT,
    FOREIGN KEY (Author_Id) REFERENCES Author(Author_Id)
);

CREATE TABLE Member (
    Member_Id INT PRIMARY KEY,
    Member_Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    Join_Date DATE
);

CREATE TABLE Borrowing (
    Borrow_Id INT PRIMARY KEY,
    Book_Id INT,
    Member_Id INT,
    Issue_Date DATE,
    Return_Date DATE,
    FOREIGN KEY (Book_Id) REFERENCES Book(Book_Id),
    FOREIGN KEY (Member_Id) REFERENCES Member(Member_Id)
);

CREATE TABLE Fine (
    Fine_Id INT PRIMARY KEY,
    Borrow_Id INT,
    Fine_Amount DECIMAL(8,2),
    Payment_Status VARCHAR(20),
    FOREIGN KEY (Borrow_Id) REFERENCES Borrowing(Borrow_Id)
);

SHOW TABLES;

INSERT INTO Author VALUES
(1, 'R.K. Narayan', 'India'),
(2, 'Chetan Bhagat', 'India'),
(3, 'J.K. Rowling', 'United Kingdom'),
(4, 'Agatha Christie', 'United Kingdom'),
(5, 'Paulo Coelho', 'Brazil');

INSERT INTO Book VALUES
(101, 'Malgudi Days', 1, 'Fiction', 5),
(102, 'Five Point Someone', 2, 'Novel', 4),
(103, 'Harry Potter', 3, 'Fantasy', 6),
(104, 'Murder on the Orient Express', 4, 'Mystery', 3),
(105, 'The Alchemist', 5, 'Fiction', 7);

INSERT INTO Member VALUES
(201, 'Arun Kumar', 'arun@gmail.com', '9876543210', '2026-01-10'),
(202, 'Priya', 'priya@gmail.com', '9876543211', '2026-02-15'),
(203, 'Rahul', 'rahul@gmail.com', '9876543212', '2026-03-05'),
(204, 'Divya', 'divya@gmail.com', '9876543213', '2026-04-20'),
(205, 'Karthik', 'karthik@gmail.com', '9876543214', '2026-05-12');

INSERT INTO Borrowing VALUES
(301, 101, 201, '2026-06-01', '2026-06-10'),
(302, 102, 202, '2026-06-03', '2026-06-15'),
(303, 103, 203, '2026-06-05', '2026-06-12'),
(304, 104, 204, '2026-06-08', '2026-06-20'),
(305, 105, 205, '2026-06-10', '2026-06-18');

INSERT INTO Fine VALUES
(401, 301, 0.00, 'Paid'),
(402, 302, 20.00, 'Paid'),
(403, 303, 0.00, 'No Fine'),
(404, 304, 50.00, 'Pending'),
(405, 305, 30.00, 'Pending');
SELECT * FROM Author;
SELECT * FROM Book;
SELECT * FROM Member;
SELECT * FROM Borrowing;
SELECT * FROM Fine;
SELECT Book.Book_Name, Author.Author_Name
FROM Book
JOIN Author
ON Book.Author_Id = Author.Author_Id;
SELECT Category, COUNT(*) AS Total_Books
FROM Book
GROUP BY Category;
SELECT COUNT(*) AS Total_Books
FROM Book;
SELECT COUNT(*) AS Total_Members
FROM Member;

SELECT Borrowing.Borrow_Id, Member.Member_Name,
       Borrowing.Issue_Date, Borrowing.Return_Date
FROM Borrowing
JOIN Member
ON Borrowing.Member_Id = Member.Member_Id;
SELECT Book.Book_Name, COUNT(Borrowing.Book_Id) AS Total_Borrowed
FROM Book
JOIN Borrowing
ON Book.Book_Id = Borrowing.Book_Id
GROUP BY Book.Book_Name
ORDER BY Total_Borrowed DESC;
SELECT Member.Member_Name, COUNT(Borrowing.Borrow_Id) AS Total_Borrowings
FROM Member
JOIN Borrowing
ON Member.Member_Id = Borrowing.Member_Id
GROUP BY Member.Member_Name
ORDER BY Total_Borrowings DESC;
SELECT Book.Category, COUNT(Borrowing.Borrow_Id) AS Total_Usage
FROM Book
JOIN Borrowing
ON Book.Book_Id = Borrowing.Book_Id
GROUP BY Book.Category;
SELECT SUM(Fine_Amount) AS Total_Fine
FROM Fine;
SELECT Fine.Fine_Id, Member.Member_Name,
       Fine.Fine_Amount, Fine.Payment_Status
FROM Fine
JOIN Borrowing
ON Fine.Borrow_Id = Borrowing.Borrow_Id
JOIN Member
ON Borrowing.Member_Id = Member.Member_Id
WHERE Fine.Payment_Status = 'Pending';
SELECT Member.Member_Name, COUNT(Borrowing.Borrow_Id) AS Total_Borrowings
FROM Member
JOIN Borrowing
ON Member.Member_Id = Borrowing.Member_Id
GROUP BY Member.Member_Name
ORDER BY Total_Borrowings DESC
LIMIT 1;
SELECT Category, SUM(Available_Copies) AS Total_Available
FROM Book
GROUP BY Category;
SELECT Author.Author_Name, COUNT(Book.Book_Id) AS Total_Books
FROM Author
JOIN Book
ON Author.Author_Id = Book.Author_Id
GROUP BY Author.Author_Name
ORDER BY Total_Books DESC;
SELECT * FROM Fine
WHERE Payment_Status = 'Paid';
SELECT SUM(Fine_Amount) AS Pending_Fine
FROM Fine
WHERE Payment_Status = 'Pending';
SELECT Book.Book_Name
FROM Book
LEFT JOIN Borrowing
ON Book.Book_Id = Borrowing.Book_Id
WHERE Borrowing.Book_Id IS NULL;
SELECT COUNT(*) AS Total_Borrowing_Records
FROM Borrowing;
SELECT AVG(Fine_Amount) AS Average_Fine
FROM Fine;
SELECT
(SELECT COUNT(*) FROM Author) AS Total_Authors,
(SELECT COUNT(*) FROM Book) AS Total_Books,
(SELECT COUNT(*) FROM Member) AS Total_Members,
(SELECT COUNT(*) FROM Borrowing) AS Total_Borrowings,
(SELECT SUM(Fine_Amount) FROM Fine) AS Total_Fine;
SELECT Book.Book_Name, Book.Category,
       COUNT(Borrowing.Borrow_Id) AS Total_Borrowed
FROM Book
JOIN Borrowing
ON Book.Book_Id = Borrowing.Book_Id
GROUP BY Book.Book_Name, Book.Category;
SELECT Payment_Status,
       COUNT(*) AS Total_Records,
       SUM(Fine_Amount) AS Total_Amount
FROM Fine
GROUP BY Payment_Status;
SELECT Author.Author_Name,
       Book.Book_Name,
       Book.Category
FROM Author
JOIN Book
ON Author.Author_Id = Book.Author_Id
ORDER BY Author.Author_Name;
SELECT Member.Member_Name,
       Book.Book_Name,
       Borrowing.Issue_Date,
       Borrowing.Return_Date
FROM Borrowing
JOIN Member
ON Borrowing.Member_Id = Member.Member_Id
JOIN Book
ON Borrowing.Book_Id = Book.Book_Id;
SELECT Book_Name, Available_Copies
FROM Book
ORDER BY Available_Copies DESC;
SELECT Borrow_Id, Book_Id, Member_Id,
       Issue_Date, Return_Date
FROM Borrowing
ORDER BY Issue_Date;
SELECT Member.Member_Name,
       Book.Book_Name,
       Fine.Fine_Amount,
       Fine.Payment_Status
FROM Fine
JOIN Borrowing
ON Fine.Borrow_Id = Borrowing.Borrow_Id
JOIN Member
ON Borrowing.Member_Id = Member.Member_Id
JOIN Book
ON Borrowing.Book_Id = Book.Book_Id;
SELECT Book.Book_Name,
       COUNT(Borrowing.Borrow_Id) AS Borrow_Count
FROM Book
JOIN Borrowing
ON Book.Book_Id = Borrowing.Book_Id
GROUP BY Book.Book_Name
HAVING COUNT(Borrowing.Borrow_Id) >= 1
ORDER BY Borrow_Count DESC;
SELECT Member.Member_Name,
       COUNT(Borrowing.Borrow_Id) AS Total_Borrowings
FROM Member
JOIN Borrowing
ON Member.Member_Id = Borrowing.Member_Id
GROUP BY Member.Member_Name
HAVING COUNT(Borrowing.Borrow_Id) > 1;
SELECT Book_Name, Available_Copies
FROM Book
WHERE Available_Copies <= 4;
SELECT SUM(Available_Copies) AS Total_Available_Copies
FROM Book;
SELECT AVG(Available_Copies) AS Average_Available_Copies
FROM Book;
SELECT MAX(Fine_Amount) AS Highest_Fine
FROM Fine;
SELECT MIN(Fine_Amount) AS Lowest_Fine
FROM Fine;
SELECT Category, COUNT(*) AS Book_Count
FROM Book
GROUP BY Category;
SELECT SUM(Fine_Amount) AS Collected_Fine
FROM Fine
WHERE Payment_Status = 'Paid';
SELECT SUM(Fine_Amount) AS Pending_Amount
FROM Fine
WHERE Payment_Status = 'Pending';
SELECT
    (SELECT COUNT(*) FROM Book
     WHERE Available_Copies > 0) AS Available_Books,

    (SELECT COUNT(*) FROM Borrowing) AS Total_Borrowings,

    (SELECT COUNT(*) FROM Fine
     WHERE Payment_Status = 'Pending') AS Pending_Fines,

    (SELECT SUM(Fine_Amount) FROM Fine
     WHERE Payment_Status = 'Paid') AS Collected_Fine;