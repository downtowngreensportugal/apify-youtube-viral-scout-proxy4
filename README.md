# YouTube Viral Scout Proxy (apify/youtube-scraper) — v0.2 (flat)

Estrutura pronta para GitHub → Apify "Import from GitHub".

## Como usar
1) Faz upload destes ficheiros na **raiz** do teu repositório (sem subpastas).
2) Apify Console → Actors → New → **Import from GitHub**.
3) Em Settings → **Environment variables**, adiciona `APIFY_TOKEN` (Secret).
4) Build → Run com o input:
```json
{
  "forwardInput": { "searchQuery": "microgreens", "maxResults": 25 },
  "lastHours": 24, "topN": 5
}
```

## O que faz
- Corre `apify/youtube-scraper`
- Poll até terminar (SUCCEEDED / erro claro)
- Filtra vídeos ≤ 24h, calcula ViralVelocityScore
- Devolve Top-N no dataset e em KEY_VALUE_STORE/OUTPUT
