SELECT * FROM MemberTypes

CREATE TABLE Countries (
	CountryId INT PRIMARY KEY IDENTITY(1,1),
	CountryName NVARCHAR(50) UNIQUE NOT NULL
	);

SELECT * FROM Members

INSERT INTO Countries (CountryName) VALUES ('Sverige'), ('Storbritanien'), ('USA'),('Japan');

CREATE TABLE Members (
	MemberID INT PRIMARY KEY IDENTITY(1,1),
	FirstName NVARCHAR(100) NOT NULL,
	LastName NVARCHAR(100) NOT NULL,
	Email NVARCHAR(200) UNIQUE NOT NULL,
	MemberTypesId INT NOT NULL,
	FOREIGN KEY (MemberTypesID) REFERENCES MemberTypes(MemberTypesId)
);

INSERT INTO Members (FirstName, LastName, Email, MemberTypesId)
VALUES('Bengt', 'Bergström', 'beng@domain.com', 2),
	('Cecilia', 'Carlsson', 'cecilia@domain.com', 3),
	('David', 'Danielsson', 'david@doamin.com', 1),
	('Eva', 'Eriksson', 'eva@domain.com', 2);


CREATE TABLE Authors (
	AuthorId INT PRIMARY KEY IDENTITY(1,1),
	FirstName NVARCHAR(100) NOT NULL,
	LastName NVARCHAR(100) NOT NULL,
	CountryId INT NOT NULL,
	FOREIGN KEY (CountryId) REFERENCES Countries(CountryId)
	);

SELECT * FROM Authors

CREATE TABLE Books (
	BookId INT PRIMARY KEY IDENTITY (1,1),
	Title NVARCHAR(MAX) NOT NULL,
	PublicationYear INT
	);

CREATE TABLE BookAuthors (
	BookId INT NOT NULL,
	AuthorId INT NOT NULL,
	PRIMARY KEY (BookId, AuthorId),
	FOREIGN KEY (BookId) REFERENCES Books(BookId) ON DELETE CASCADE,
	FOREIGN KEY (AuthorId) REFERENCES Authors(AuthorId) ON DELETE CASCADE
	);

CREATE TABLE Loans (
	LoanId INT PRIMARY KEY IDENTITY(1,1),
	BookId INT NOt NULL,
	MemberId INT NOT NULL,
	LoanDate DATE NOT NULL,
	ReturnDate DATE,
	FOREIGN KEY (BookId) REFERENCES Books(BookId),
	FOREIGN KEY (MemberId) REFERENCES Members(MemberId)
	);

	INSERT INTO Authors (FirstName, LastName, CountryId) 
	VALUES('Astrid', 'Lindgren', 1),
		('Stieg', 'Larsson', 1),
		('J.K', 'Rowling', 2),
		('George', 'Orwell', 2),
		('Haruki', 'Murakami', 4);

INSERT INTO Books (Title, PublicationYear) 
	VALUES ('Pippi Långstrump', 1945),
			('Millenium', 2005),
			('Harry Potter', 1997),
			('1984', 1949),
			('Djurmarmen', 1945),
			('Norska Skogen', 1987);

SELECT * FROM Books

INSERT INTO BookAuthors (BookId,AuthorId) 
	VALUES(1,1),
			(2,2),
			(3,3),
			(4,4),
			(5,4),
			(6,5);

SELECT * FROM BookAuthors

INSERT INTO Loans (BookId, MemberId, LoanDate, ReturnDate)
	VALUES(1, 1, '2025-01-01', '2025-01-15'),
			(3, 2, '2025-02-04', NULL),
			(4, 1, '2025-02-06', NULL),
			(2, 3, '2025-02-10', '2025-03-10'),
			(5, 2, '2025-02-10', NULL);

SELECT COUNT (*) AS Antal_Members FROM Members;
SELECT COUNT (*) AS Antal_Authors FROM Authors;
SELECT COUNT (*) AS Antal_Books FROM Books;
SELECT COUNT (*) AS Antal_BookAuthors FROM BookAuthors;
SELECT COUNT (*) AS Antal_Loans FROM Loans;