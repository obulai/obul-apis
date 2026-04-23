# Polymer Pay API Marketplace

Polymer Pay is the **universal API gateway for the agent economy**. It proxies requests to x402-enabled APIs and handles payment automatically — no crypto wallet, no USDC, no gas fees. One `POLYMER_PAY_API_KEY`, consolidated billing, scoped keys with spending caps. Pay-per-use access to any supported service.

## What is x402?

[x402](https://www.x402.org/) is an open payment protocol (by Coinbase) that uses HTTP 402 for instant, per-request stablecoin payments. Polymer Pay abstracts x402 away entirely — you just make normal HTTP Started

1. requests.

## Getting **Sign up** at [my.pay.polymerlabs.org/dashboard/api-keys](https://my.pay.polymerlabs.org/dashboard/api-keys) (free, ~30 seconds)
2. **Set your API key** as an environment variable:
   ```sh
   export POLYMER_PAY_API_KEY="polymer_pay_live_139f82dc-aef7-4060-bbbf-c96e018e"
   ```
3. **Make requests** through the proxy. URL pattern:
   ```
   https://pay.polymerlabs.org/proxy/{scheme}/{host}{path}
   ```
   All requests must include the `x-polymer-pay-api-key` header.

## Available APIs by Category

| Category | Subcategories | Count |
|----------|---------------|-------|
| **Coding** | LLM, AI Inference, Storage, Auth, Messaging, Utility, Blockchain | 11 |
| **Entertainment** | Image Gen, Audio Gen, Video Gen, Prediction, Weather, Travel | 10 |
| **Productivity** | Search, Research, SERP, Scraping, Data, Document, Extraction, Enrichment, Intelligence, Signals | 32 |
| **Social Media** | Twitter, Far caster, Reddit, Multi-platform | 5 |
| **Polymer Pay** | Infrastructure, Tool | 3 |

### Coding (11 APIs)
LLM, Zai, Pinata, DIDit, Textbelt, Chronos, Nansen, Spraay, x402engine-chain, Dome

### Entertainment (10 APIs)
x402engine-image, x402engine-audio, Genbase, Tavus, Quiver, BlackSwan, Precip, Amadeus, FlightAware, Google Maps

### Productivity (32 APIs)
Firecrawl, Exa, Jina, Linkup, Parallel, Perplexity, Tavily, SearchAPI, Valyu, Sybil, GEO, x402engine-web, Aviato, Notte, Olostep, Riveter, Scrapegraph, Apollo, Hunter, BrandDev, Coresignal, Ocean, OpenMart, PeopleDataLabs, PredictLeads, SixtyFour, Tomba, Logo, Clado, ContactOut, API Optimizer, API Errors

### Social Media (5 APIs)
Twit, ClawAPI X, Neynar, Reddit, Scrape-Creators

### Polymer Pay (3 APIs)
Proxy, CLI, API Finder

## API Finder

Need help finding the right API? Use the **API Finder** skill to search, browse, and install skills directly from this catalog.

### Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/polymerpay/polymer-pay-apis/main/skills/polymer-pay-api-finder/install.sh | bash
```

### Usage

```bash
# Search for an API by keyword
node skills/polymer-pay-api-finder/scripts/search.js "scrape website"

# List all APIs in a category
node skills/polymer-pay-api-finder/scripts/list.js "web-scraping"

# Get details about a specific skill
node skills/polymer-pay-api-finder/scripts/fetch.js polymer-pay-firecrawl

# Install a skill to ~/.claude/skills/
node skills/polymer-pay-api-finder/scripts/install.js polymer-pay-firecrawl
```

## Use Cases

### Run Your Entire GTM Workflow Directly in Claude Code

Just ran a full prospect enrichment pipeline, without writing a single line of code:

1. **Found the prospect's email** (Hunter)
2. **Enriched the company data** (BrandDev)
3. **Found a phone number** (Tomba)
4. **Ready to send an SMS** (Textbelt)

That's 4 different APIs, stitched together in one conversation. Every API on Polymer Pay works as a Claude Code skill — just install and go.

### Single Skill Examples

- **Enrich a lead** — Use Apollo or Coresignal (Productivity → Enrichment)
- **Scrape a website** — Use Firecrawl (Productivity → Scraping)
- **Generate images** — Use Genbase (Entertainment → Image Gen)
- **Send SMS** — Use Textbelt (Coding → Messaging)

### Compound (Multi-Skill) Examples

- **Lead Generation Engine**: Search (Exa) → Enrich (Apollo) → Verify (Hunter) → Enrich Company (BrandDev)
- **Market Research**: Scrape (Firecrawl) → Analyze (Jina) → Visualize (FreePik)
- **Crypto Portfolio Monitor**: Price Data (Nansen) → Wallet Analysis (Zapper) → Alerts (Telegram via some integration)
- **Content Pipeline**: Search (Perplexity) → Scrape (Firecrawl) → Publish (Neynar)
- **Security Audit**: Scrape Contract (Etherscan/Ordiscan) → Analyze (Blocksec) → Report (Orac)

These APIs work seamlessly in **OpenClaw**, **TinyClaw**, or **vanilla Claude Code** — just add your `POLYMER_PAY_API_KEY` and start building.

## Audit Script Usage

The upstream audit script lives at `scripts/audit-upstreams.ts`.

Prerequisite:

```bash
export PRIVATE_KEY=0x...
```

Run all skills:

```bash
npm run audit
```

Run one skill only:

```bash
npm run audit -- --skill polymer-pay-agentmail
```

Use endpoint overrides:

```bash
npm run audit -- --overrides scripts/endpoint-overrides.json
```

Run one skill with overrides and update an existing results JSON (upsert by skill):

```bash
npm run audit -- --skill polymer-pay-agentmail --overrides scripts/endpoint-overrides.json --results-json scripts/audit-results/<run-id>/results.json
```

Write output JSON to a custom path:

```bash
npm run audit -- --output-json /tmp/audit-results.json
```
