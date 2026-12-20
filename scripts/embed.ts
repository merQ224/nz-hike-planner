import pg from "pg";

const pool = new pg.Pool({ connectionString: process.env.DATABASE_URL });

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

async function embed(text: string): Promise<number[]> {
  const result = await fetch(`${process.env.OLLAMA_URL}/api/embed`, {
    method: "POST",
    headers: { "Content-Type": "application/json"},
    body: JSON.stringify({ model: "nomic-embed-text", input: text }),
  });

  if (!result.ok) {
    throw new Error(`Error: Call to Ollama API ${result.status}`);
  }

  const data = await result.json() as { embeddings: number[][] };
  return data.embeddings[0];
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