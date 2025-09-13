-- ==============================
-- RATTRAPAGE SQL & NoSQL
-- Projet : Gestion de bibliothèque
-- ==============================

-- 1️⃣ Création des tables

CREATE TABLE Authors (
    author_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author_id INT,
    published_year INT,
    genre VARCHAR(50),
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

CREATE TABLE Borrowers (
    borrower_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);

CREATE TABLE Loans (
    loan_id INT PRIMARY KEY,
    book_id INT,
    borrower_id INT,
    loan_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (borrower_id) REFERENCES Borrowers(borrower_id)
);

-- 2️⃣ Insertions d'exemple

INSERT INTO Authors VALUES
(1, 'J.K. Rowling', 'UK'),
(2, 'George R.R. Martin', 'USA'),
(3, 'Haruki Murakami', 'Japan');

INSERT INTO Books VALUES
(1, 'Harry Potter and the Philosopher''s Stone', 1, 1997, 'Fantasy'),
(2, 'Harry Potter and the Chamber of Secrets', 1, 1998, 'Fantasy'),
(3, 'A Game of Thrones', 2, 1996, 'Fantasy'),
(4, 'A Clash of Kings', 2, 1998, 'Fantasy'),
(5, 'Kafka on the Shore', 3, 2002, 'Fiction');

INSERT INTO Borrowers VALUES
(1, 'Alice', 'alice@test.com'),
(2, 'Bob', 'bob@test.com');

INSERT INTO Loans VALUES
(1, 1, 1, '2025-01-01', '2025-01-15'),
(2, 3, 2, '2025-02-01', NULL),
(3, 5, 1, '2025-03-01', '2025-03-10');

-- 3️⃣ Requêtes SQL avancées

-- 1️⃣ JOIN : Livres avec leur auteur
SELECT Books.title, Authors.name AS author_name
FROM Books
JOIN Authors ON Books.author_id = Authors.author_id;

-- 2️⃣ GROUP BY : Nombre de livres par auteur
SELECT Authors.name, COUNT(Books.book_id) AS nb_books
FROM Books
JOIN Authors ON Books.author_id = Authors.author_id
GROUP BY Authors.name;

-- 3️⃣ JOIN + WHERE : Livres empruntés par Alice
SELECT Borrowers.name, Books.title, Loans.loan_date
FROM Loans
JOIN Borrowers ON Loans.borrower_id = Borrowers.borrower_id
JOIN Books ON Loans.book_id = Books.book_id
WHERE Borrowers.name = 'Alice';

-- 4️⃣ ORDER BY : Livres les plus récents
SELECT title, published_year
FROM Books
ORDER BY published_year DESC;

-- 5️⃣ GROUP BY + HAVING : Auteurs avec plus de 1 livre
SELECT Authors.name, COUNT(Books.book_id) AS nb_books
FROM Books
JOIN Authors ON Books.author_id = Authors.author_id
GROUP BY Authors.name
HAVING COUNT(Books.book_id) > 1;
