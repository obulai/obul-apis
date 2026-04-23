---
name: polymer-pay-searchapi
description: 'USE THIS SKILL WHEN: the user wants to scrape SERPs from Google, YouTube,
  Amazon, eBay, Reddit, and 100+ other platforms. SearchAPI provides real-time SERP
  scraping for various platforms.'
endpoints:
- path: /api/v1/search
  method: GET
  price: $0.01
  description: Google search
- path: /api/v1/search
  method: GET
  price: $0.01
  description: YouTube videos
- path: /api/v1/search
  method: GET
  price: $0.01
  description: YouTube channel
- path: /api/v1/search
  method: GET
  price: $0.01
  description: YouTube comments
- path: /api/v1/search
  method: GET
  price: $0.01
  description: Amazon products
- path: /api/v1/search
  method: GET
  price: $0.01
  description: eBay listings
- path: /api/v1/search
  method: GET
  price: $0.01
  description: Walmart products
- path: /api/v1/search
  method: GET
  price: $0.01
  description: TikTok profile
- path: /api/v1/search
  method: GET
  price: $0.01
  description: Instagram profile
- path: /api/v1/search
  method: GET
  price: $0.01
  description: Reddit ads
- path: /api/v1/search
  method: GET
  price: $0.01
  description: Meta/Facebook ads
- path: /api/v1/search
  method: GET
  price: $0.01
  description: LinkedIn ads
- path: /api/v1/search
  method: GET
  price: $0.01
  description: TikTok ads
- path: /api/v1/search
  method: GET
  price: $0.01
  description: Apple App Store
- path: /api/v1/search
  method: GET
  price: $0.01
  description: TripAdvisor
- path: /api/v1/search
  method: GET
  price: $0.01
  description: Airbnb listings
metadata:
  polymer-pay-skill:
    emoji: 🔍
    requires:
      env:
      - POLYMER_PAY_API_KEY
      primaryEnv: POLYMER_PAY_API_KEY
registries: {}
provider: orthogonal
---

# SearchAPI

Real-time SERP scraping API — Search YouTube, Google, Amazon, TikTok, Instagram, and 100+ other platforms through the Polymer Pay proxy. No API key needed — payment is handled automatically.

## Authentication

All requests route through the Polymer Pay proxy. Include your Polymer Pay API key in every request:

```json
{
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

Base URL: `https://pay.polymerlabs.org/proxy/https/x402.orth.sh/searchapi`

To get an Polymer Pay API key, sign up at **https://my.pay.polymerlabs.org/dashboard/api-keys**.

## Common Operations

### Search Google

Search Google for web results.

**Pricing:** $0.01

```json
{
  "method": "GET",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/searchapi/api/v1/search",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "params": {
    "engine": "google",
    "q": "artificial intelligence news",
    "num": 10
  }
}
```

**Response:** JSON with Google search results.

### Search YouTube Videos

Search YouTube for videos.

**Pricing:** $0.01

```json
{
  "method": "GET",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/searchapi/api/v1/search",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "params": {
    "engine": "youtube",
    "q": "python tutorial"
  }
}
```

**Response:** JSON with YouTube video results.

### Search Amazon Products

Search Amazon product listings.

**Pricing:** $0.01

```json
{
  "method": "GET",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/searchapi/api/v1/search",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "params": {
    "engine": "amazon",
    "q": "wireless headphones",
    "amazon_domain": "amazon.com"
  }
}
```

**Response:** JSON with Amazon product results.

### Get YouTube Video Details

Get detailed info about a YouTube video.

**Pricing:** $0.01

```json
{
  "method": "GET",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/searchapi/api/v1/search",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "params": {
    "engine": "youtube_video",
    "video_id": "dQw4w9WgXcQ"
  }
}
```

**Response:** JSON with YouTube video details.

## When to Use

- **SERP scraping** — User needs search engine results for various platforms
- **Product search** — User wants Amazon, eBay, Walmart product data
- **Social media** — User needs TikTok, Instagram, YouTube data
- **Ads research** — User wants to research ads on various platforms

## Best Practices

- **Set engine** — Use the appropriate engine parameter for each platform
- **Specify domain** — For Amazon/eBay, specify the correct domain
- **Use pagination** — Use page and next_page_token for multiple results
- **Filter results** — Use available filters (price, date, etc.)
- **For errors** — See @skills/polymer-pay-api-errors/SKILL.md for complete error code reference and troubleshooting
