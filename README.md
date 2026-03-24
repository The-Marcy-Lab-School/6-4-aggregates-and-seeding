# 6-4 Aggregates & Seeding

Lecture code for [Aggregates & Seeding](https://marcylabschool.gitbook.io/marcy-lab-school-docs/mod-6-databases/4-aggregates-and-seeding).

## Setup

Run the seed file to create and populate `games_db`:

**Mac:**
```sh
psql -f games_seed.sql
```

**Windows/WSL:**
```sh
sudo -u postgres psql -f games_seed.sql
```

Then connect:

```sh
psql games_db          # Mac
sudo -u postgres psql games_db   # Windows/WSL
```

## Files

- `games_seed.sql` — creates and seeds the `games_db` database
- `queries.sql` — aggregate and GROUP BY practice queries
