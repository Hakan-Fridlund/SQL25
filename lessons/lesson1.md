# Sammanfattning lektion 1
# 1.1 Databaser i verksamhet och analys

- **Databas:** En organiserad samling data som kan sparas, sökas och uppdateras.
- **Databashanterare (DBMS):** Programvara som hanterar databaser, exempelvis Microsoft SQL Server.
- **Relationsdatabas:** Organiserar data i tabeller som kan kopplas samman.
- **Tabell:** Samlar data om en viss typ av företeelse, exempelvis beställningar.
- **Rad (post):** Representerar en specifik förekomst, exempelvis en beställning.
- **Kolumn (attribut):** Beskriver en egenskap, exempelvis beställningsdatum.
- **Entitet:** Något vi vill lagra information om, exempelvis en kund eller beställning.
- **SQL (Structured Query Language):** Språk som används för att hämta, lägga till, ändra och ta bort data samt hantera databasens struktur.
- **T-SQL:** Microsoft SQL Servers variant av SQL.

### Viktigt att komma ihåg

- En rad representerar en specifik händelse eller förekomst, inte nödvändigtvis ett unikt objekt. Samma bok kan exempelvis förekomma på flera utlåningsrader.
- Data måste tolkas i sitt sammanhang. Ett resultat visar vad som registrerats, men inte alltid varför något har hänt.
- SQL används för att hämta rätt data för vidare analys, exempelvis i Python.

# 1.2 Nycklar och relationer

- **Primärnyckel (PK):** Identifierar varje rad unikt i en tabell. Värdet måste vara unikt och får aldrig vara NULL.
- **Främmande nyckel (FK):** Hänvisar till en primärnyckel i en annan tabell och skapar en koppling mellan tabellerna.
- **En till många (1:N):** En rad i en tabell kan kopplas till flera rader i en annan. Exempel: En medlem kan ha flera utlåningar. Den främmande nyckeln placeras på många-sidan.
- **En till en (1:1):** En rad i en tabell kan kopplas till högst en rad i en annan tabell.
- **Många till många (M:N):** Flera rader i två tabeller kan kopplas till varandra. Löses med en kopplingstabell som innehåller främmande nycklar till båda tabellerna.
- **Sammansatt primärnyckel:** Flera kolumner kombineras för att identifiera en rad unikt. Det är kombinationen som måste vara unik, inte varje värde för sig.
- **Referensintegritet:** Säkerställer att en främmande nyckel hänvisar till en rad som faktiskt finns i den andra tabellen.

**Kom ihåg:** Primärnyckeln identifierar en rad, främmande nyckeln kopplar ihop tabeller och relationerna beskriver hur tabellernas rader hör ihop.

# 1.3 Normalisering i praktiken

**Normalisering** innebär att organisera data i flera tabeller för att undvika onödig dubbellagring och minska risken för fel.

- **Första normalformen (1NF):** Varje fält ska innehålla ett värde, inte en lista. Varje rad ska kunna identifieras med en nyckel.
- **Andra normalformen (2NF):** Tabellen ska uppfylla 1NF. Alla kolumner som inte ingår i nyckeln ska bero på hela primärnyckeln, inte bara en del av den.
- **Tredje normalformen (3NF):** Tabellen ska uppfylla 2NF. Kolumner som inte ingår i nyckeln ska inte vara beroende av andra kolumner som inte heller ingår i nyckeln.

**Exempel:** Om en elev läser flera kurser behöver elevens namn inte upprepas vid varje kursregistrering. Lägg i stället elever, kurser och kursregistreringar i separata tabeller och koppla ihop dem med nycklar.

**Varför normalisera?**
- Undvika att samma uppgifter lagras på flera ställen.
- Minska risken för motstridiga uppgifter.
- Göra det enklare att lägga till, ändra och ta bort information.

**Kom ihåg:** 1NF handlar om enskilda värden, 2NF om beroenden till hela nyckeln och 3NF om att undvika beroenden mellan kolumner utanför nyckeln. Målet är en tydlig databasstruktur, inte så många tabeller som möjligt.

# 1.4 Läs och förstå ett databasschema

Ett **databasschema** beskriver hur en databas är uppbyggd: vilka tabeller, kolumner, nycklar, datatyper och relationer som finns.

- **ER-diagram:** Visar tabellerna och hur de hänger ihop.
- **Primärnyckel (PK):** Identifierar varje rad unikt i en tabell.
- **Främmande nyckel (FK):** Kopplar ihop tabeller genom att hänvisa till en annan tabells primärnyckel.
- **NULL:** Betyder att ett värde saknas. Kolumnen tillåter att värdet saknas.
- **NOT NULL:** Innebär att kolumnen måste innehålla ett värde.

**Vanliga datatyper i SQL Server:**
- `int` – heltal.
- `nvarchar` – text med stöd för olika språk och tecken.
- `date` – datum utan klockslag.
- `decimal` – exakta decimaltal, exempelvis priser.
- `float` – ungefärliga decimaltal.

**Bra att veta:**
- Telefonnummer och postnummer lagras ofta som text eftersom de kan innehålla inledande nollor.
- `IDENTITY` används i SQL Server för automatisk numrering av ID-värden.
- `decimal(8,2)` innebär totalt 8 siffror, varav 2 decimaler.

**Kom ihåg:** Ett databasschema är en karta över databasen. Det visar hur informationen är organiserad och hur tabellerna kopplas ihop, men inte vilka uppgifter som faktiskt finns lagrade i tabellerna.

# 1.6 Från modell till tabeller och data

En datamodell beskriver hur information organiseras i tabeller och hur tabellerna hänger ihop.

När modellen skapas i SQL bestämmer man:
- Tabeller och kolumner.
- Datatyper.
- Nycklar och regler (constraints).

En tabell kan finnas utan att innehålla någon data.

## Databasens tabeller

Exempel från bibliotekets databas:

| Tabell | Innehåll |
|---|---|
| `Members` | Medlemmar |
| `MemberTypes` | Medlemstyper |
| `Loans` | Lån mellan medlemmar och böcker |
| `Countries` | Länder |
| `Authors` | Författare |
| `Books` | Böcker |
| `BooksAuthors` | Koppling mellan böcker och författare |

Att dela upp exempelvis `Name` i `FirstName` och `LastName` kan underlätta sökning och sortering. Det är ett designval, inte ett krav för första normalformen.

## Viktiga SQL-kommandon

| Kommando | Funktion |
|---|---|
| `CREATE DATABASE` | Skapar en databas |
| `CREATE TABLE` | Skapar en tabell |
| `INSERT INTO` | Lägger till data (rader) |
| `SELECT` | Hämtar data |
| `USE` | Väljer databas |

**Skillnaden mellan CREATE och INSERT:**
- `CREATE TABLE` skapar tabellens struktur.
- `INSERT INTO` lägger till poster i tabellen.

I CRUD motsvarar `INSERT` operationen Create.

## Datatyper och constraints

När en tabell skapas bestäms varje kolumns datatyp och vilka regler som gäller.

Exempel:

```sql
CREATE TABLE MemberTypes (
    MemberTypesId int IDENTITY(1,1) PRIMARY KEY,
    TypeName nvarchar(20) NOT NULL UNIQUE
);
```

- `int` – heltal.
- `IDENTITY(1,1)` – automatiskt löpnummer som börjar på 1 och ökar med 1.
- `PRIMARY KEY` – unik identifierare för varje rad.
- `nvarchar(20)` – text med maximalt 20 tecken.
- `NOT NULL` – kolumnen får inte vara tom (`NULL`).
- `UNIQUE` – värdet måste vara unikt.