## Things I learned along the way

- **Windows PowerShell 5.1 broke the macrons.** My first seed load turned Wairēre and Pouākai into `Wair?re` and `Pou?kai`. PowerShell converts text to ASCII when you pipe it into another program, so the macrons were replaced before Postgres saw them. The fix was to stop piping: copy the file into the container with `docker compose cp` and run it with `psql -f`.
- **A `CHECK` constraint lets `NULL` through**, because `NULL IN (...)` is unknown, not false. Columns with allowed values also need `NOT NULL`.
- **`ON CONFLICT (name) DO NOTHING`** makes the seed safe to rerun, but it also means edits to existing rows in the seed file are ignored.