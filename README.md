# 6-4 Aggregates & Seeding

Lecture code for [Aggregates & Seeding](https://marcylabschool.gitbook.io/marcy-lab-school-docs/mod-6-databases/4-aggregates-and-seeding).

## Setup

**1. Create the database:**

```sh
createdb games_db                    # Mac
sudo -u postgres createdb games_db   # Windows/WSL
```

**2. Run the seed file to populate it:**

```sh
psql -f games_seed.sql                    # Mac
sudo -u postgres psql -f games_seed.sql   # Windows/WSL
```

**3. Connect:**

```sh
psql games_db                        # Mac
sudo -u postgres psql games_db       # Windows/WSL
```

## Files

- `games_seed.sql` — creates the schema and seeds `games_db` with sample data
- `queries.sql` — aggregate and GROUP BY practice queries
