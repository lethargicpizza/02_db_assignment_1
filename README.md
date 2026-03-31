# Inlämningsuppgift 1: SQLite (Individuell)

**Utlämnad:** 2025-10-16  
**Deadline:** 2025-10-23 kl 08:00  
**Tid:** 1 vecka  
**Betyg:** G/IG  
**Fork Project:** <https://github.com/EduEdugrade/02_db_assignment_1>

---

## Syfte

Denna uppgift syftar till att ge dig grundläggande färdigheter i att:

- Skapa och designa en SQLite-databas
- Arbeta med tabeller och relationer
- Utföra CRUD-operationer med SQL
- Använda DB Browser/DataGrip för SQLite

---

## Uppgiftsbeskrivning

Skapa en SQLite-databas om ett **valfritt ämne** som intresserar dig.

### Krav

#### 1. Databasstruktur

- Minst **2 tabeller** med relation mellan dem
- Varje tabell ska ha en **primary key**
- Minst **1 foreign key** som kopplar tabellerna
- Relevanta datatyper för alla kolumner
- Constraints där det är relevant (NOT NULL, UNIQUE, etc.)

#### 2. Data

- Minst **5 rader data** per tabell
- Data ska vara relevant och meningsfull (inte bara test1, test2, etc.)

#### 3. SQL-operationer

Utför och dokumentera följande operationer i DB Browser/DataGrip:

1. **3 INSERT statements** - Lägg till nya rader
2. **2 SELECT med WHERE** - Sök med olika villkor
3. **1 SELECT med JOIN** - Koppla samman dina tabeller
4. **1 UPDATE** - Uppdatera befintlig data
5. **1 DELETE** - Ta bort en rad

---

## Exempel på domäner

Välj något du är intresserad av:

- 🎬 **Filmer och Regissörer**
  - Tabeller: Movies, Directors
  - Relation: En film har en regissör, en regissör kan ha flera filmer

- 🎵 **Låtar och Artister**
  - Tabeller: Songs, Artists
  - Relation: En låt har en artist, en artist kan ha flera låtar

- 🍕 **Restauranger och Maträtter**
  - Tabeller: Restaurants, Dishes
  - Relation: En maträtt tillhör en restaurang, en restaurang kan ha flera maträtter

- 🎮 **Spel och Plattformar**
  - Tabeller: Games, Platforms
  - Relation: Ett spel kan finnas på en plattform, en plattform kan ha flera spel

**Du får välja egen domän!** Det viktiga är att du har minst 2 tabeller med en relation.

---

## Inlämning

Lämna in via GitHub-länk (med korreck kloningsadress "<https://github.com/your-username/your-repo.git>"):

### 1. Databasfil

- `database.db` - Din SQLite-databasfil

### 2. SQL-fil med queries

- `queries.sql` - Alla dina SQL-kommandon med kommentarer

**Exempel på struktur:**

```sql
-- Skapa tabeller

-- INSERT: Lägg till data

-- ... fler INSERT

-- SELECT med WHERE

-- SELECT med JOIN

-- UPDATE

-- DELETE
```

### 3. Screenshots (valfritt men rekommenderat)

- Skärmdumpar från DB Browser/DataGrip som visar:
  - Din databasstruktur
  - Exempel på dina queries och resultat

### 4. `reflections.md`

- Kort beskrivning av din databas
- Vilket ämne du valde och varför
- Vad du lärde dig under uppgiften
- Vad du tyckte var svårt och var lätt

---

## Bedömning

### Godkänt (G)

För att få godkänt ska du:

- ✅ Ha skapat minst 2 tabeller med korrekt relation (foreign key)
- ✅ Ha minst 5 rader data per tabell
- ✅ Ha utfört alla 8 SQL-operationer korrekt:
  - 3 INSERT
  - 2 SELECT med WHERE
  - 1 SELECT med JOIN
  - 1 UPDATE
  - 1 DELETE
- ✅ Dokumenterat alla queries i en `.sql`-fil med kommentarer
- ✅ Lämnat in alla filer enligt instruktionerna

### Icke Godkänt (IG)

Om du:

- ❌ Saknar tabeller eller relationer
- ❌ Har för lite data
- ❌ Inte utfört alla SQL-operationer
- ❌ Inte dokumenterat dina queries

Om du använt materialet från lektionen, t.ex:

- 📚 **Böcker och Författare** (Books, Authors, Loans)
- 🛒 **Produkter och Kategorier** (Products, Categories)
- 👥 **Studenter och Kurser** (Students, Courses)
- 🏪 **Kunder** (Customers)

Dessa exempel används i lektionsmaterialet och får **inte** användas i inlämningen.

---

## Tips

1. **Börja enkelt** - Välj en domän du känner till
2. **Planera först** - Skissa dina tabeller på papper innan du skapar dem
3. **Testa ofta** - Kör dina queries i DB Browser/DataGrip för att se att de funkar
4. **Kommentera** - Förklara vad varje query gör

---

## Vanliga frågor

**Q: Måste jag använda AUTOINCREMENT för primary keys?**
A: Ja, det är rekommenderat för SQLite.

**Q: Kan jag ha fler än 2 tabeller?**
A: Ja, gärna! Men minst 2 krävs.

**Q: Måste jag använda DB Browser/DataGrip?**
A: Ja, för denna uppgift ska du använda DB Browser/DataGrip för SQLite.

**Q: Kan jag använda JDBC/Java-kod?**
A: Nej, denna uppgift fokuserar på ren SQL i DB Browser/DataGrip. JDBC kommer i gruppuppgiften.

---

## Resurser

- [SQLite Tutorial](https://www.sqlitetutorial.net/)
- [W3Schools SQL](https://www.w3schools.com/sql/)
- [DB Browser för SQLite](https://sqlitebrowser.org/)
- [SQL Joins Explained](https://www.w3schools.com/sql/sql_join.asp)
- [DataGrip (installera helst via ToolBox)](https://www.jetbrains.com/datagrip/)

---

**Lycka till! 🚀**
