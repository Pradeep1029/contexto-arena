# Contexto Arena

Multiplayer competitive Contexto: a real-time word race where every guess returns a
rank from #1 (the secret) down. First to hit #1 takes the round with 100 points;
everyone else scores `round(100 / best rank)` when the timer runs out.
Up to 8 players per room, 3/5/7 rounds, 30,000-word dictionary ranked by meaning
(prebuilt MiniLM int8 vectors — no ML at runtime).

The game bundle (server, client, prebuilt word vectors) is fetched as a zip in the
Dockerfile; this repo holds only the deploy wrapper. `node server.mjs` serves
`/healthz` and the WebSocket game on `$PORT`.

Source of the bundle: `contexto-arena.zip` from the build chat.
