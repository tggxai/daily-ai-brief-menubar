# Daily AI Brief for the macOS Menu Bar

[简体中文](README.zh-CN.md)

A small native macOS app that keeps the most useful AI news and Bilibili video opportunities one click away. It includes a reusable Codex skill for researching and generating the feed.

This repository contains **only** the Daily AI Brief app and its brief-generation skill. It does not include the rest of the original content-production project.

## What it does

- Adds a newspaper icon to the macOS menu bar
- Shows the top ranked AI stories and links to their primary sources
- Recommends three differentiated Bilibili content opportunities
- Highlights the strongest video idea, hook, promise, and thumbnail text
- Refreshes automatically every 30 minutes
- Opens the full web briefing in one click
- Reads a public JSON feed without accounts, API keys, analytics, or background tracking

The included `daily-ai-brief` Codex skill:

- Uses Wuhan time (`Asia/Shanghai`)
- Covers the previous day, or the previous weekend on Monday
- Groups news by OpenAI, Google, Anthropic, Moonshot, DeepSeek, and Other
- Ranks stories by importance, viewer interest, and originality
- Compares recent Bilibili AI coverage and finds under-covered angles
- Avoids repeating news already published
- Produces the JSON consumed by the menu-bar app

## Requirements

- macOS 14 or later
- Apple silicon
- Xcode 16 / Swift 6 for building from source

## Install the app

Download the latest ZIP from [Releases](https://github.com/tggxai/daily-ai-brief-menubar/releases), unzip it, and move **Daily AI Brief.app** to `/Applications`.

The downloadable build is ad-hoc signed, not notarized. On first launch, macOS may require **Control-click → Open**.

To start it automatically, add the app in **System Settings → General → Login Items**.

## Build from source

```bash
git clone https://github.com/tggxai/daily-ai-brief-menubar.git
cd daily-ai-brief-menubar
swift test
./scripts/build-app.sh
open "dist/Daily AI Brief.app"
```

The build script creates `dist/Daily AI Brief.app` and applies an ad-hoc signature.

## Install the Codex skill

Copy the skill directory into your personal Codex skills:

```bash
cp -R skills/daily-ai-brief ~/.codex/skills/
```

Then ask Codex:

> Use `$daily-ai-brief` to create today’s AI brief, compare recent Bilibili coverage, and recommend the strongest video opportunity.

The skill instructions and feed schema are in [`skills/daily-ai-brief`](skills/daily-ai-brief).

## Feed

The app currently reads:

```text
https://tggai.cn/content-agent/data/daily-brief-en.json
```

The feed contract is documented in [`feed-schema.md`](skills/daily-ai-brief/references/feed-schema.md). To use another feed, change `BriefService.defaultFeedURL` in `Sources/DailyAIBrief/BriefService.swift` and rebuild.

## Privacy

The app makes an HTTPS GET request to the configured feed and opens source links only when selected. It does not read browser sessions, Codex data, passwords, or local project files.

## License

[MIT](LICENSE)
