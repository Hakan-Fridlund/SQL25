# Sammanfattning lektion 2
# 2.1  SELECT – läsa och sammanfatta data

- **SELECT** väljer vilka kolumner som ska visas. **FROM** anger tabellen och **WHERE** filtrerar vilka rader som ska hämtas.
- **ORDER BY** sorterar resultatet. ASC = stigande och DESC = fallande ordning. **TOP** begränsar antalet rader.
- **NULL** betyder att ett värde saknas. Använd `IS NULL` eller `IS NOT NULL` för att kontrollera saknade värden.
- **INNER JOIN** kopplar ihop tabeller genom att matcha gemensamma värden, exempelvis ID.
![Lesson 2.1](../images/lesson2_1.png)
- **COUNT, SUM, AVG, MIN och MAX** används för att räkna och sammanfatta data.
- **GROUP BY** grupperar rader för sammanfattningar. **WHERE** filtrerar rader före grupperingen medan **HAVING** filtrerar grupper efteråt.
- **CONCAT** slår ihop text och **DATEDIFF** räknar skillnaden mellan datum.  
- **LIKE** Villkor: matchar ett mönster (wildcard) fungerar som ett enklare regex (regular expression)
- **IN** Villkor: matchar ett värde i en lista.
- **BETWEEN** Villkor: matchar ett värde i ett intervall
- **IS NULL** Villkor: matchar om värdet är NULL (IS NOT NULL)
![Lesson 2.2](../images/lesson2_2.png)
```sql
Exempel:  
SELECT   
	CONCAT(m.FirstName, ' ', m.LastName) AS Medlem,  
	b.Title AS Titel,  
	l.LoanDate AS Lånedatum,  
	DATEDIFF(DAY, l.loanDate, GETDATE()) AS Antal_dagar  
FROM Loans l  
INNER JOIN Members m ON l.MemberId = m.MemberID  
INNER JOIN Books b ON l.BookId = b.BookId  
WHERE l.ReturnDate IS NULL  
```