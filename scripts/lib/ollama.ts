export async function embed(text: string): Promise<number[]> {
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