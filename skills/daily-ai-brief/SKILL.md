---
name: daily-ai-brief
description: Research, rank, deduplicate, and package a weekday AI news brief for a Bilibili creator, including recent Bilibili coverage analysis and original video opportunities. Use when creating a morning AI briefing, updating the Daily AI Brief menu-bar feed, comparing AI news with Bilibili coverage, or choosing a timely AI video topic.
---

# Daily AI Brief

Produce a concise, evidence-backed briefing that prioritizes useful, original video opportunities instead of repeating every AI announcement.

## Workflow

1. Establish the reporting window in `Asia/Shanghai`.
   - Tuesday through Friday: cover the previous calendar day.
   - Monday: cover the previous Saturday and Sunday.
   - Do not include older news merely to fill a category.
2. Read the project's published-news archive when one exists. Exclude stories already published unless a material new development changes the story.
3. Research primary sources for OpenAI, Google, Anthropic, Moonshot, DeepSeek, and other important AI organizations.
4. Verify dates, product names, availability, and major claims. Cite the primary source for every included story.
5. Review recent relevant Bilibili AI videos.
   - Record which topics and angles already have substantial coverage.
   - Identify useful angles that creators have not covered or have covered poorly.
   - Treat search results and video metadata as coverage signals, not proof of technical claims.
6. Score candidate stories from 1–5 on:
   - Importance: consequence for users, creators, or the AI industry.
   - Viewer interest: likely curiosity and practical relevance for Chinese Bilibili viewers.
   - Originality: opportunity to add a distinct angle rather than repeat existing coverage.
7. Group selected stories under OpenAI, Google, Anthropic, Moonshot, DeepSeek, and Other. Omit empty groups.
8. Recommend three content opportunities that fit one of these brand lanes:
   - AI / tech: firsthand tests, clear explanations, creator workflows, and skeptical comparisons.
   - Lifestyle / family: how technology changes ordinary work, parenting, relationships, or home life.
9. Choose one best video opportunity. Explain why it is timely, differentiated, and credible for the creator to make.
10. Save the published brief to the project's archive, then update the menu-bar feed using the schema in `references/feed-schema.md`.

## Output

Write the human-readable brief first:

- Reporting window and Wuhan-time update label
- Ranked stories grouped by company
- One-paragraph summary and primary-source link per story
- Importance, viewer-interest, and originality scores
- Bilibili coverage signal for each story
- Three original content opportunities
- One best video recommendation with hook, promise, suggested thumbnail text, and “why now”
- Deduplication note listing the archive checked

Then, when a menu-bar feed is requested, read `references/feed-schema.md` and create valid UTF-8 JSON matching it. Keep ranks unique and sequential. Use absolute HTTPS source URLs.

## Quality Checks

Before finishing:

- Remove news outside the reporting window.
- Remove previously published stories without a material update.
- Replace secondary reporting with primary sources where possible.
- Separate verified facts from inference.
- Confirm that the recommended topic is not merely the highest-profile announcement.
- Make the recommendation specific enough to become a script, not a generic news category.
