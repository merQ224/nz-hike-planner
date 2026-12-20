import { pool } from "./lib/db.ts";
import { embed } from "./lib/ollama.ts";

type SearchResult = {
  name: string;
  distance: number;
};

async function main() {
    const question = process.argv[2];

    if (!question) {
        console.error(`Usage: npm run search -- ${question}`);
        process.exitCode = 1;
        return;
    }

    const embedding = await embed("search_query: " + question);

    const result = await pool.query<SearchResult> (
        "SELECT name, embedding <=> $1::vector AS distance FROM hikes ORDER BY distance ASC LIMIT 5", [JSON.stringify(embedding)]
    );

    for (const row of result.rows) {
        console.log(`${row.distance.toFixed(3)} ${row.name}`);
    }

    await pool.end();
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});