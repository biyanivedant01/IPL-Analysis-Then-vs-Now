# IPL Then vs Now — 17 Seasons, 1095 Matches

## Project Overview
An end-to-end data analysis project examining how IPL cricket has evolved 
across 17 seasons (2008–2024), challenging conventional wisdom about what 
actually wins matches. The analysis splits data into Classic (2008–2021) 
and Modern (2022–2024) eras to identify structural shifts in the game.

---

## Business Problem
Cricket analysts and team management often rely on conventional wisdom — 
win the toss, choose to field, let your chasers do the rest. But does 
the data actually support these assumptions? And has the game changed 
enough that old strategies no longer apply?

---

## Dataset
- **Source:** Kaggle — IPL Complete Dataset
- **matches.csv** — 1,095 matches across 17 seasons
- **deliveries.csv** — 260,920 ball-by-ball delivery records
- **Coverage:** IPL 2008–2024 (seasons 1–17)

---

## Tools Used
- **Microsoft Excel** — Data cleaning and quality checks
- **SQL Server** — Exploratory and business-focused analysis (6 queries)
- **Power BI** — 3-page interactive dashboard

---

## Approach

### 1. Data Cleaning (Excel)
- Standardized season column to single year integers
- Handled null values in city, winner, and result_margin columns
- Verified deliveries table structure and ball-by-ball integrity

### 2. SQL Analysis
Six analytical queries covering:
- Toss win vs match win rate by era
- Average first innings score trend by season
- Bat first vs chase win % by era
- Powerplay vs death over runs for winning teams
- Average winning margin by result type and era
- Toss decision frequency vs actual win rate by era

### 3. Power BI Dashboard (3 pages)
- **Executive Summary** — headline KPIs, scoring trend, toss myth
- **Myth vs Reality** — four data-backed myth busters with era comparison
- **IPL Playbook** — strategic decision framework based on findings

---

## Key Findings

### Captains haven't adapted to the data
Despite fielding first becoming less effective in the modern era (win rate 
dropped from 55.7% to 46.3%), captains are choosing to field more — 74.9% 
of tosses vs 61.6% in the classic era. Teams are doubling down on a 
strategy that has stopped working.

### The toss is essentially a coin flip
Toss winners won only 51% of classic era matches and just 46% of modern 
era matches — statistically no better than chance. The toss advantage is 
a myth.

### Batting first has become more viable
Chasing won 55.5% of classic era matches but only 48.6% of modern era 
matches. The chasing advantage has reversed as first innings scores have 
climbed.

### Scores are rising sharply
Average first innings scores rose from ~165 in the classic era to 189 
in 2024 — the highest ever recorded in this dataset.

### Death overs matter more than powerplay
Winning teams consistently score more in death overs (overs 16-20) than 
powerplay (overs 1-6) across both eras, suggesting finishing acceleration 
matters more than explosive starts.

### Chasing margins are tightening
Successful chases now average only 5.90 wickets in hand vs 6.26 in the 
classic era — big totals are putting more pressure on chasing teams even 
when they succeed.

---

## Dashboard Preview
![Executive Summary](Executive_Summary.png)
![Myth vs Reality](Myth_vs_Reality.png)
![IPL Playbook](IPL_Playbook.png)

---

## Data Limitations
Analysis covers IPL 2008–2024. IPL 2025 and 2026 seasons are not included 
due to data availability at time of analysis. Reports suggest IPL 2026 saw 
a resurgence in chasing success, which may indicate the bat first trend 
identified here is cyclical rather than permanent. Future analysis 
incorporating 2025–26 data may revise the batting first finding.

---

## SQL Queries
All 6 analytical queries are available in `IPL_Analysis.sql`
