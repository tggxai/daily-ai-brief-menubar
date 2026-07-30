# Menu-Bar Feed Schema

Create one JSON object with these required fields:

```json
{
  "date": "July 30, 2026",
  "window": "Signals from July 29",
  "timezone": "Asia/Shanghai",
  "updatedLabel": "Updated at 09:00 Wuhan time",
  "stories": [
    {
      "company": "OpenAI",
      "headline": "Clear factual headline",
      "summary": "What changed and why it matters.",
      "rank": 1,
      "signal": "High interest · low Bilibili coverage",
      "sourceUrl": "https://example.com/primary-source"
    }
  ],
  "opportunities": [
    {
      "title": "Specific working video title",
      "angle": "The differentiated editorial angle.",
      "format": "Hands-on test",
      "fit": "AI / tech",
      "coverage": "Under-covered on Bilibili"
    }
  ],
  "topPick": {
    "eyebrow": "BEST VIDEO OPPORTUNITY",
    "title": "The recommended video",
    "promise": "What the viewer will understand or gain.",
    "hook": "The opening tension or question.",
    "thumbnailText": "Short Chinese cover text",
    "whyNow": "Why this should be made now"
  }
}
```

Constraints:

- Use exactly three `opportunities`.
- Give every story a unique integer `rank`, beginning at 1.
- Keep `sourceUrl` as an absolute HTTPS URL to a primary source.
- Keep `thumbnailText` short enough for a Bilibili cover.
- Encode the file as UTF-8 without comments or trailing commas.
- The macOS app displays the first three ranked stories and all three opportunities.
