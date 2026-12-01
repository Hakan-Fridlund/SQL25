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

