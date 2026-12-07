SELECT TOP 3 Title, PublicationYear
FROM Books
ORDER BY PublicationYear ASC


SELECT
	Members.FirstName,
	Members.LastName,
	MemberTypes.TypeName AS Medlemskap
FROM Members m
INNER JOIN MemberTypes ON Members.MemberTypesId = MemberTypes.MemberTypesId


SELECT 
	b.Title,
	CONCAT(a.FirstName,' ', a.LastName) AS Author,
	c.CountryName AS Land
FROM Books b
INNER JOIN BookAuthors ba ON b.BookId = ba.BookId
INNER JOIN Authors a ON ba.AuthorId = a.AuthorId
INNER JOIN Countries c ON a.CountryId = c.CountryId


SELECT 
	CONCAT(m.FirstName, ' ', m.LastName) AS Medlem,
	b.Title AS Titel,
	l.LoanDate AS Lånedatum,
	DATEDIFF(DAY, l.loanDate, GETDATE()) AS Antal_dagar
FROM Loans l
INNER JOIN Members m ON l.MemberId = m.MemberID
INNER JOIN Books b ON l.BookId = b.BookId
WHERE l.ReturnDate IS NULL