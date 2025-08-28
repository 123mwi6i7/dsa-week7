-- Author table
CREATE TABLE Author (
  authorId INT PRIMARY KEY,
  authorName VARCHAR(100) NOT NULL
);

-- Book table
CREATE TABLE Book (
  bookId INT PRIMARY KEY,
  title VARCHAR(100) NOT NULL
);

-- Junction table to represent Many-to-Many
CREATE TABLE BookAuthor (
  bookId INT,
  authorId INT,
  PRIMARY KEY (bookId, authorId),
  FOREIGN KEY (bookId) REFERENCES Book(bookId),
  FOREIGN KEY (authorId) REFERENCES Author(authorId)
);

-- Insert sample data
INSERT INTO Author(authorId,authorName) VALUES (1, 'Ngugi wa Thiong\'o'), (2, 'Chimamanda Adichie'),(3,'Damilare Kuku');
INSERT INTO Book(bookId,title) VALUES (101, 'The River Between'), (102, 'Half of a Yellow Sun'),(103,'Nearly all men in Lagos are Mad');
select * from book;
-- Link authors to books
INSERT INTO BookAuthor(bookId,authorId) VALUES 
(101, 1), -- Ngugi wrote The River Between
(102, 2), -- Chimamanda wrote Half of a Yellow Sun
(102, 1), -- Ngugi also contributed to Half of a Yellow Sun
(103,3); -- Damilare Kuku book


-- Join to see the relationship
SELECT B.title, A.authorName
FROM Book B
INNER JOIN BookAuthor BA ON B.bookId = BA.bookId
INNER JOIN Author A ON BA.authorId = A.authorId;