# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Repo Is

The **Polymer Pay API Marketplace** — a collection of pay-per-use APIs accessed through the Polymer Pay proxy (`pay.polymerlabs.org`). Each API is wrapped as a skill that AI agents can use with just an `POLYMER_PAY_API_KEY`.

There is no application code, no build system, no tests. The repo is documentation only.

## Repository Structure

```
apis.json                           # API marketplace manifest (lists all 61 skills)
skills/                             # All skills directory
  <service-name>/
    SKILL.md                        # Skill definition file
registry.md                         # Registry reference and publishing guide
plugins/                            # Legacy plugin structure (deprecated)
```

### Skill Categories

| Category | Skills |
|----------|--------|
| Infrastructure | polymer-pay-proxy, pinata, cnvrting, didit, textbelt |
| Web Scraping | firecrawl, browserbase, zyte, minifetch, x402engine-web, aviato, fiber, notte, nyne, olostep, riveter, scrapegraph |
| Web Search | firecrawl-search, exa, jina, parallel, perplexity, tavily, searchapi, valyu |
| Social Media | x-search, neynar, reddit, scrape-creators |
| Blockchain/DeFi | coingecko, heyelsa, zapper, slamai, silverback, blocksec, x402engine-chain, ordiscan, dome |
| Image/Audio/Video | freepik, x402engine-image, x402engine-audio, dtelecom, aibeats, genbase, nano-banana, nano-banana-2, tavus, zai |
| Security/Risk | orac, blackswan |
| Lead Enrichment | stableenrich, brand-dev, coresignal, openmart, predictleads, sixtyfour, tomba, apollo, hunter, logo |
| Weather Data | precip |

## Skill File Format

Every `SKILL.md` follows this structure:

1. **YAML frontmatter** — `name` (kebab-case), `description`, `homepage`, `metadata.polymer-pay-skill` (emoji, requires.env, requires.primaryEnv), `registries` (dict of registry → published slug)
2. **H1 title** — Service name
3. **Overview paragraph** — What the service does, that it's pay-per-use through Polymer Pay
4. **Authentication** — Always the same Polymer Pay proxy pattern with `x-polymer-pay-api-key: {{POLYMER_PAY_API_KEY}}` header and the base URL
5. **Common Operations** (3-5) — Each with H3 header, description, `**Pricing:** $X.XX`, JSON request example, and response description
6. **Endpoint Pricing Reference** — Table of all endpoints with price and purpose
7. **When to Use** — Bullet list of use cases
8. **Best Practices** — Service-specific tips
9. **Error Handling** — Table of error codes, causes, and solutions

## Key Conventions

- A linter auto-reformats SKILL.md on save (table alignment, YAML arrays, line wrapping) — do not revert linter changes
- Skill name in frontmatter must NOT include "x402"
- Pricing always in dollar amounts (e.g., `$0.01`), never credits
- All request examples use full Polymer Pay proxy URLs: `https://pay.polymerlabs.org/proxy/https/<upstream-host>/...`
- All requests include `Content-Type: application/json` and `x-polymer-pay-api-key: {{POLYMER_PAY_API_KEY}}` headers
- Pricing tiers: `$0.00` (health checks), `$0.0001` (polling), `$0.001–$0.01` (simple queries), `$0.01–$0.05` (complex queries), `$0.05+` (heavy operations)
- When a skill is published to a registry, add a `registry-name: published-slug` entry to `registries` in that skill's frontmatter
- Registry names (keys) must match the H3 anchor IDs in `registry.md`
- The published slug is `polymer-pay-` prefixed to the skill name (e.g., `clawhub: "polymer-pay-browserbase"`)

## Writing a New Skill

Reference guide: https://github.com/dpbmaverick98/Agent_Army_Skills/blob/main/Agent_Army_Skills_Polymer_Pay/how-to-write-polymer-pay-skills.md

Workflow: (1) Research the service's x402 API thoroughly via web search, (2) use an existing skill under `skills/` as a template, (3) create `skills/<service-name>/SKILL.md`.
