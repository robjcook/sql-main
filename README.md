# sql-main

Hands-on practice repo for the [SQL Learning Plan](https://github.com/robjcook/sync/blob/main/sql-learning-plan.md): a seven-phase walk through SQL on PostgreSQL 17, using a **bookmarks / reading-list** database that grows each phase.

## Progress

| Phase | Topic | Status |
| --- | --- | --- |
| 1 | Setup and single-table queries | In progress — see below |
| 2 | Joins (`tags`, `bookmark_tags`) | |
| 3 | Aggregation and grouping | |
| 4 | Subqueries, CTEs, window functions | |
| 5 | Data modeling, constraints, indexes | |
| 6 | Transactions and `EXPLAIN` | |
| 7 | Injection, migrations, application use | |

## Quick start

Requires Docker. No local Postgres or `psql` install is needed; `psql` runs inside the container.

```bash
make up        # start Postgres 17, create schema, load seed data
make phase1    # run all ten Phase 1 queries
make psql      # interactive shell
```

Other targets: `make bulk` adds 1,000 synthetic bookmarks (`generate_series`), `make reset` wipes the volume and re-runs `db/init/*.sql`, `make down` stops the container and keeps the data.

Connection details if you want a GUI client ([DBeaver](https://dbeaver.io), [TablePlus](https://tableplus.com)): `localhost:5432`, database `bookmarks`, user `postgres`, password `postgres`. This is a throwaway local database, not a pattern for real credentials.

## Layout

```
docker-compose.yml     Postgres 17 with a healthcheck
db/init/               runs once, in filename order, on first start of an empty volume
  001_schema.sql         users, bookmarks
  002_seed.sql           6 users, 24 bookmarks with fixed timestamps
queries/phase-1/       one file per exercise, each with a comment on what it teaches
scripts/               optional extras (bulk data)
Makefile               wrappers around docker compose + psql
```

Schema changes made by editing `db/init/` only take effect on a fresh volume, so use `make reset` after editing them. From Phase 7 onward, schema changes move to numbered up/down migration files instead.

## Phase 1 — Setup and single-table queries

**Deliverable (from the plan):** `users` and `bookmarks` seeded with at least 5 users and 20 bookmarks, plus ten hand-written `SELECT` queries covering `WHERE` with `AND`/`OR`/`IN`/`BETWEEN`/`LIKE`, `ORDER BY`, `LIMIT`/`OFFSET`, and `DISTINCT`.

| File | Covers |
| --- | --- |
| [01_unread_newest_first](queries/phase-1/01_unread_newest_first.sql) | `WHERE`, `ORDER BY ... DESC`, `LIMIT` |
| [02_and_or_precedence](queries/phase-1/02_and_or_precedence.sql) | `AND` / `OR` and parentheses |
| [03_in_list](queries/phase-1/03_in_list.sql) | `IN` |
| [04_between_dates](queries/phase-1/04_between_dates.sql) | `BETWEEN`, and why half-open ranges beat it for timestamps |
| [05_like_ilike](queries/phase-1/05_like_ilike.sql) | `LIKE` vs `ILIKE` |
| [06_order_by_multi_column](queries/phase-1/06_order_by_multi_column.sql) | multi-column, mixed-direction `ORDER BY` |
| [07_limit_offset_paging](queries/phase-1/07_limit_offset_paging.sql) | `LIMIT` / `OFFSET` with a deterministic tie-breaker |
| [08_distinct_users](queries/phase-1/08_distinct_users.sql) | `DISTINCT` |
| [09_distinct_hosts](queries/phase-1/09_distinct_hosts.sql) | `DISTINCT` on a computed expression (`substring` + regex) |
| [10_null_semantics](queries/phase-1/10_null_semantics.sql) | `NULL = NULL` vs `IS NULL` |

The files are worked examples to read and modify. The next step is writing your own variants: change the filters, break the parentheses in 02, swap `LIKE` for `ILIKE` in 05, and predict the row count before you run each one.
