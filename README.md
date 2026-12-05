# World Cup Database

A PostgreSQL and Bash project from freeCodeCamp's Relational Database course. It loads World Cup match results (final three rounds, since 2014) from a CSV file into a database and answers questions about them with SQL.

## Database design

**teams**

| Column | Type | Notes |
|---|---|---|
| team_id | SERIAL | Primary key |
| name | VARCHAR(50) | Unique, not null |

**games**

| Column | Type | Notes |
|---|---|---|
| game_id | SERIAL | Primary key |
| year | INT | Not null |
| round | VARCHAR(50) | Not null |
| winner_id | INT | References teams(team_id), not null |
| opponent_id | INT | References teams(team_id), not null |
| winner_goals | INT | Not null |
| opponent_goals | INT | Not null |

## Files

- `insert_data.sh`: reads `games.csv` and inserts the teams and games
- `queries.sh`: runs SQL queries on the data
- `worldcup.sql`: database dump

## How to run

Restore the database from the dump:

```bash
psql -U postgres < worldcup.sql
```

Run the queries:

```bash
./queries.sh
```

## Skills practised

- Table design with primary and foreign keys
- Bash scripting to load CSV data
- SQL aggregates, joins, filtering, sorting and pattern matching
