# 🏐 NCAA Volleyball Database Development

A normalized relational database modeling volleyball player performance and team statistics, built in Oracle SQL from scratch — from entity-relationship design through schema creation, real data import, and analytical SQL queries.

![Entity Relationship Diagram](images/entity-relationship-diagram.png)

---

## Overview

This project designs and builds a relational database that captures how volleyball players, teams, matches, and game-level statistics relate to one another, so that meaningful performance questions can be answered directly through SQL. It was completed end-to-end: schema design, normalization, DDL/DML implementation in Oracle, real season data import, and a set of analytical queries and views.

**Author:** Carley Saeger
**Course:** SEIS 630 – Database Management Systems & Design

## Motivation

Volleyball has been one of the most meaningful parts of my life, and this project combines that domain knowledge with database design skills relevant to a career in sports data analytics. The sport's structure — players, teams, matches, and sets — maps naturally onto a relational schema, making it an ideal domain for practicing entity-relationship modeling, normalization, and query design against a real dataset.

## Project Goals

- **Minimal goal:** Design a normalized database with all entities and relationships defined, populate it with a real dataset, and demonstrate at least five SQL queries that extract meaningful insights.
- **Stretch goal:** Incorporate a full real-season dataset, build advanced analytical queries and views, and produce a walkthrough demonstrating the working system end to end.

Both goals were met — the final build uses a real NCAA season dataset with advanced queries, views, and a recorded project walkthrough.

## Database Design

The schema is composed of six normalized tables (third normal form), each with primary keys enforcing uniqueness and foreign keys enforcing referential integrity between them:

| Table | Purpose |
|---|---|
| **Team** | Team name and home venue |
| **Person** | Player biographical info: name, grade, jersey number, height, position |
| **TeamRoster** | Links players to teams by season, with start/end dates |
| **Match** | A single match between a home and away team |
| **Set** | Set-level scores within a match |
| **StatLine** | Player-level performance stats (kills, assists, blocks, digs, aces) per match |

Design decisions that keep the schema in 3NF include separating home venue into `Team` rather than repeating it on every `Match` row, and isolating match-level stats into their own `StatLine` table rather than folding them into `Person`. Foreign keys (e.g., `StatLine.PersonID` → `Person`, `StatLine.MatchID` → `Match`) prevent orphaned records, and a `CHECK` constraint on `Grade` restricts values to `Freshman`, `Sophomore`, `Junior`, or `Senior`.

## Data Source

Data reflects the University of Wisconsin–Superior Yellowjackets' 2025 women's volleyball season, sourced from the team's public roster and box score pages:
- [UWS Volleyball Roster](https://uwsyellowjackets.com/sports/womens-volleyball/roster)
- [UWS Volleyball Statistics](https://uwsyellowjackets.com/sports/2011/11/15/WVB_1115111809.aspx)

Since UWS's official statistics were only published in PDF format, roster and box-score data were manually transcribed into structured CSVs matching the schema — a deliberate, time-consuming step taken to ensure clean, consistent data going into the database.

## What the SQL Demonstrates

The `database/` folder shows the full build, from schema to insight:

- **DDL** — `CREATE TABLE` statements with primary keys, foreign keys, and a `CHECK` constraint
- **DML** — `INSERT` statements loading real season data into every table
- **Joins & aggregation** — total and average kills per player across matches
- **Constraint enforcement** — a demonstrated `DELETE` blocked by a foreign key reference
- **Views** — a reusable `vw_PlayerTotals` view summarizing each player's season stats
- **Schema evolution** — `ALTER TABLE` to add an email column, backfilled via `UPDATE`
- **Data correction** — `UPDATE` statements correcting player positions using domain knowledge of how the roster actually played that season
- **Advanced analysis** — positional leaderboards (kills by hitter, digs by defensive specialist, assists by setter), grade-level contribution rollups, and per-match performance against the team's top conference opponent

## Key Takeaways

- Normalizing the schema up front (separating teams, players, matches, sets, and stat lines into distinct tables) eliminated redundancy and made every downstream query simpler to write correctly.
- Manually structuring real statistics data — rather than using a pre-cleaned dataset — reinforced how much clean, well-organized source data matters to a database's usability.
- The schema is intentionally general enough to extend to any team or league, not just this one season of UWS volleyball.

## Limitations

- The database currently covers a single team and a single season; expanding to a full conference or multiple seasons would require significantly more data entry given the lack of machine-readable source statistics.
- Division III statistics are less granular than what's available for Division I programs.
- Player data reflects publicly published roster and statistics information; any extension of this project to additional athletes should continue to rely only on publicly available records.

## Repository Structure

```
ncaa-volleyball-database-development/
├── database/
│   ├── schema-and-data-load.sql        # DDL (CREATE TABLE) + DML (INSERT) statements
│   ├── analysis-queries.sql            # Joins, views, constraint tests, advanced analysis
│   └── erd/
│       ├── entity-relationship-diagram.png
│       └── volleyball-erd.dmd          # Oracle SQL Developer Data Modeler file
├── data/
│   ├── team.csv
│   ├── person.csv
│   ├── team-roster.csv
│   ├── match.csv
│   ├── set.csv
│   └── statline.csv
├── presentation/
│   └── final-presentation.pptx         # Project summary slides
├── demo/
│   └── project-walkthrough.mp4         # Recorded walkthrough of the working database
├── report/
│   └── project-writeup.pdf             # Full project write-up
└── README.md
```

## Tools Used

- **Oracle SQL Developer** — schema creation, data load, and querying
- **Oracle SQL Developer Data Modeler** — entity-relationship diagramming
- **Excel** — manual data structuring prior to import

---

*This project was completed as part of SEIS 630: Database Management Systems & Design.*
