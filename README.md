# NZ Hike Planner

A small personal learning project: ask a question like *"a moderate hike near Auckland under 3 hours with good views"* and get an answer drawn from my own set of New Zealand hikes, with the sources named.

The goal is to learn RAG (retrieval-augmented generation) properly by building it myself, combining normal SQL filters (region, time, distance, difficulty) with similarity search over hike descriptions and my own notes. That combination is called hybrid search.

## Status

Work in progress.

- [x] Postgres + pgvector running in Docker Compose
- [x] `hikes` table with constraints
- [x] 18 hikes seeded (Auckland, Northland, Waikato, central North Island)
- [ ] Embeddings for each hike
- [ ] Similarity search in SQL
- [ ] Hybrid search (filters + similarity) and indexes
- [ ] TypeScript `/ask` endpoint
- [ ] Simple UI or CLI
- [ ] Stretch: a tool call (for example weather) before recommending a hike

## Run it locally

Requires Docker.

```
cp .env.example .env              # then set your own password
docker compose up -d
docker compose exec db psql -U hikes -d hikes -c "CREATE EXTENSION IF NOT EXISTS vector;"

docker compose cp db/schema.sql db:/tmp/schema.sql
docker compose exec db psql -U hikes -d hikes -f /tmp/schema.sql

docker compose cp db/seed.sql db:/tmp/seed.sql
docker compose exec db psql -U hikes -d hikes -f /tmp/seed.sql
```

Check it worked:

```
docker compose exec db psql -U hikes -d hikes -c "SELECT name, region, difficulty FROM hikes;"
```

Stop it with `docker compose stop`.

## About the data

- 18 hikes I've done or want to do. `status` is `done` or `wishlist`.
- Descriptions are short lines I wrote myself. `my_notes` holds my own experience and stays empty until I've done the hike.
- Distances and times started from an AI-generated shortlist and are being checked against the official DOC and Auckland Council pages linked in `source_url`.
- No text has been copied or scraped from other sites.