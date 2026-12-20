import { pool } from "./lib/db.ts";
import { embed } from "./lib/ollama.ts";

type HikeRow = {
  id: string;
  name: string;
  description: string;
  my_notes: string | null;
};

function buildText(hike: HikeRow): string { // decides what meaning goes on the map
  const parts = ["search_document:", hike.name, hike.description];

  if (hike.my_notes != null) {
    parts.push(hike.my_notes);
  }

  return parts.join("\n");
}

async function saveEmbedding(id: string, embedding: number[]): Promise<void> {
  await pool.query(
    "UPDATE hikes SET embedding = $1::vector, updated_at = now() WHERE id = $2",
    [JSON.stringify(embedding), id]
  );
}

async function main() {
  const result = await pool.query<HikeRow>(
    "SELECT id, name, description, my_notes FROM hikes WHERE embedding IS NULL ORDER BY id"
  );
  
  for (const row of result.rows) {
    const embedding = await embed(buildText(row));
    await saveEmbedding(row.id, embedding);
    console.log(`Embedded: ${row.name}`);
  }
  await pool.end();
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});