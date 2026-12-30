# AdventureWorks - Försäljningsanalys

## Projektbeskrivning
Detta projekt är en del av en examinerande uppgift i en kurs i SQL och baseras på databasen AdventureWorks2025. 

Projektet syftar till att undersöka:
- Vilka produktkategorier som står för störst respektive minst försäljningsbelopp.
- Hur försäljningsbeloppet varierar mellan olika månader. 
- Hur försäljningen skiljer sig mellan regioner och om regionen med högst försäljning också har flest kunder. 

Projektet innehåller även en återanvändbar periodrapport där en Pythonfunktion tar emot start- och slutdatum som argument. Rapporten möjliggör jämförelser av försäljningsbelopp mellan olika tidsperioder.

SQL används för att hämta, sammanfoga och sammanställa data, medan Python används för presentation, visualisering och vidare bearbetning av resultaten.

Analyserna kan ge verksamheten beslutsunderlag för exempelvis lagerplanering, inköp och sortimentsutveckling. 

## Projektstruktur

```text
adventureworks_sales_analysis/
├── .gitignore
├── README.md
├── adventureworks_analysis.ipynb
├── requirements.txt
└── sql/
    ├── 00_restore_database.sql
    ├── 01_explore_database.sql
    ├── 02_category_sales.sql
    ├── 03_monthly_sales.sql
    ├── 04_regional_sales.sql
    ├── 05_validation.sql
    └── 06_period_comparison.sql
```

- `adventureworks_analysis.ipynb` – Notebook med analyser, visualiseringar, kontrollberäkningar och resultattolkningar.
- `requirements.txt` – Projektets Pythonberoenden.
- `.gitignore` – Anger vilka filer och mappar som ska undantas från versionshantering.
- `sql/` – SQL-skript för återställning av databasen, utforskning, analyser och kontrollberäkningar.

## Installation och tekniska förutsättningar

### Förutsättningar

- Python
- SQL Server
- Databasen AdventureWorks2025
- ODBC Driver 18 for SQL Server
- En miljö med stöd för Jupyter Notebook

### Installation av Pythonberoenden

En virtuell Pythonmiljö rekommenderas för att isolera projektets beroenden.

Installera projektets beroenden genom att köra följande kommando
från projektets huvudmapp med den virtuella miljön aktiverad:

```bash
python -m pip install -r requirements.txt
```

## Anslutning och körning:

1. Säkerställ att SQL Server är igång och att databasen
   AdventureWorks2025 är återställd från den tillhandahållna
   backupfilen.
2. Öppna `adventureworks_analysis.ipynb`.
3. Välj den Pythonmiljö där projektets beroenden har installerats.
4. Anpassa anslutningsinställningarna i notebooken efter den
   aktuella SQL Server-miljön.
5. Ange lösenord vid behov.
6. Kör notebookens celler i ordning.

Backupfilen ingår inte i projektets repository.
Lösenord anges vid körning vid behov och lagras inte i koden.