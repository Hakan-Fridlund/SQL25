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


# 2.2  SELECT – Ändra data med kontroll  

- **UPDATE** ändrar befintliga värden i en tabell. **SET** anger vad som ska ändras och **WHERE** väljer vilka rader som påverkas.  
![Lesson 2.2](../images/lesson2_3.png)
- **DELETE FROM** tar bort hela rader ur en tabell. Utan WHERE försöker kommandot ta bort alla rader.
- Kontrollera alltid vilka rader som påverkas innan du kör UPDATE eller DELETE. Ett felaktigt eller saknat WHERE kan ändra eller ta bort mer data än tänkt.
- **TRANSACTION** samlar ändringar som kan bekräftas med `COMMIT` eller återställas med `ROLLBACK`. ROLLBACK fungerar bara innan transaktionen har bekräftats.
- **Foreign keys** kan hindra radering av rader som andra tabeller hänvisar till. `ON DELETE CASCADE` innebär att kopplade rader också tas bort automatiskt.
- **Soft delete** innebär att en rad markeras som borttagen i stället för att raderas. Exempelvis kan `IsDeleted = 1` betyda borttagen och `0` betyda aktiv. Raden finns fortfarande kvar i databasen.
![Lesson 2.2](../images/lesson2_4.png)

# 2.3 Kombinera tabeller och räkna rätt

- **JOIN** kopplar ihop tabeller genom att matcha gemensamma värden med hjälp av **ON**. En rad kan förekomma flera gånger om den har flera matchningar.
- **INNER JOIN** visar endast rader som har matchningar i båda tabellerna.
- **LEFT JOIN** behåller alla rader från den vänstra tabellen, även om matchning saknas. Saknade värden visas som NULL.
- **RIGHT JOIN** behåller alla rader från den högra tabellen. **FULL JOIN** behåller alla rader från båda tabellerna.
![Lesson 2.2](../images/lesson2_5.png)
- **COUNT(*)** räknar alla resultatrader, medan **COUNT(kolumn)** bara räknar värden som inte är NULL. **COUNT(DISTINCT kolumn)** räknar unika värden.
- **ON** bestämmer vilka rader som matchar. **WHERE** filtrerar resultatet efter kopplingen.
- För att hitta rader utan matchning kan man använda `WHERE kolumn IS NULL`, exempelvis `WHERE o.OrderId IS NULL`.
![Lesson 2.2](../images/lesson2_6.png)
- **CASE** väljer ett värde beroende på villkor. **COALESCE** returnerar det första värdet som inte är NULL.

# 2.4 - Forma resultat med funktioner

- **CASE** skapar kategorier utifrån villkor. Det första uppfyllda `WHEN` avgör resultatet. `ELSE` används om inget villkor uppfylls.
- **NULL** betyder saknat eller okänt värde. Det är inte samma sak som `0` eller tom text (`N''`). Använd `IS NULL` för att kontrollera saknade värden.
- **COALESCE** returnerar det första värdet som inte är `NULL`.
- **CONCAT** sätter ihop text och behandlar `NULL` som tom text. Strängaddition med `+` ger däremot `NULL` om någon del är `NULL`.
- Textfunktioner:
  - `UPPER` / `LOWER` – gör text till stora / små bokstäver.
  - `TRIM` – tar bort mellanslag i början och slutet.
  - `SUBSTRING` – hämtar en del av en text.
  - `REPLACE` – ersätter text.
  - `CHARINDEX` – hittar textens position.
  - `LEN` – räknar tecken, men inte avslutande mellanslag.
- Datumfunktioner:
  - `DATEADD` – lägger till eller drar ifrån tid.
  - `DATEDIFF` – räknar passerade gränser för en tidsenhet, inte alltid faktisk förfluten tid.
  - `YEAR` / `MONTH` – hämtar år / månad.
  - `GETDATE()` – hämtar aktuellt datum och tid.
  - `DATENAME` – hämtar exempelvis månadens namn.
  - `EOMONTH` – ger månadens sista datum.  
![Lesson 2.2](../images/lesson2_7.png)
- **CAST** omvandlar ett värde till en annan datatyp. Datatypen påverkar beräkningar: heltalsdivision kan ta bort decimaler. Omvandla därför före divisionen när decimaler behövs.
- Rätt räkneenhet är viktig vid beräkningar. JOIN kan skapa flera rader för samma kund, vilket kan leda till dubbelräkning.
- Uttryck i `SELECT` formar resultatet utan att ändra uppgifterna i tabellen.