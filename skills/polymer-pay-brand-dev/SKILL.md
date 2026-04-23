---
name: polymer-pay-brand-dev
description: API to personalize your product with logos, colors, and company info
  from any domain. Extract fonts, screenshots, styleguides, and more.
endpoints:
- path: /v1/brand/retrieve
  method: GET
  price: $0.03
  description: Get full brand data from domain
- path: /v1/brand/retrieve-by-name
  method: GET
  price: $0.03
  description: Get brand by company name
- path: /v1/brand/retrieve-by-ticker
  method: GET
  price: $0.03
  description: Get brand by stock ticker
- path: /v1/brand/retrieve-by-email
  method: GET
  price: $0.03
  description: Get brand from email domain
- path: /v1/brand/retrieve-by-isin
  method: GET
  price: $0.03
  description: Get brand by ISIN
- path: /v1/brand/retrieve-simplified
  method: GET
  price: $0.03
  description: Get simplified brand data
- path: /v1/brand/fonts
  method: GET
  price: $0.03
  description: Extract font information
- path: /v1/brand/styleguide
  method: GET
  price: $0.03
  description: Extract design system
- path: /v1/brand/screenshot
  method: GET
  price: $0.03
  description: Take website screenshot
- path: /v1/brand/naics
  method: GET
  price: $0.03
  description: Classify NAICS code
- path: /v1/brand/transaction_identifier
  method: GET
  price: $0.03
  description: Identify by transaction
- path: /v1/brand/ai/query
  method: POST
  price: $0.03
  description: AI extract data points
- path: /v1/brand/ai/products
  method: POST
  price: $0.03
  description: Extract product info
metadata:
  polymer-pay-skill: 🎨
  requires.env: POLYMER_PAY_API_KEY
  requires.primaryEnv: POLYMER_PAY_API_KEY
registries: {}
provider: orthogonal
---

# Brand.dev

API to personalize your product with logos, colors, and company info from any domain. Extract font information, screenshots, styleguides, NAICS codes, and use AI to extract product data from websites.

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

Base URL: `https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev`

To get an Polymer Pay API key, sign up at **https://my.pay.polymerlabs.org/dashboard/api-keys**.

## Common Operations

### Retrieve Brand Data

Get logos, backdrops, colors, industry, description, and more from any domain.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/retrieve?domain=stripe.com",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

Returns brand colors, logos, fonts, industry classification, and descriptive text.

### Extract Fonts

Get font information from a brand's website including font families, usage statistics, and fallbacks.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/fonts?domain=google.com",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

### Get Stylguide

Extract comprehensive design system information including colors, typography, spacing, and UI components.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/styleguide?domain=stripe.com",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

### Take Screenshot

Capture a screenshot of a website with viewport or full-page options.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/screenshot?domain=stripe.com",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

### Retrieve by Ticker

Get brand information using a stock ticker symbol.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/retrieve-by-ticker?ticker=AAPL",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

### Classify NAICS Code

Classify a brand into a 2022 NAICS code.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/naics?input=stripe.com",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

### AI Query

Use AI to extract specific data points from a brand's website.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/ai/query",
  "method": "POST",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "domain": "stripe.com",
    "data_to_extract": [
      {"field": "product_name", "description": "The main product name"},
      {"field": "pricing_model", "description": "How they charge customers"}
    ]
  }
}
```

### Extract AI Products

Extract product information from a brand's website using AI.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/ai/products",
  "method": "POST",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "domain": "stripe.com",
    "maxProducts": 10
  }
}
```

### Retrieve by Email

Get brand information from an email address domain.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/retrieve-by-email?email=contact@stripe.com",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

### Retrieve by Name

Get brand information using a company name.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/retrieve-by-name?name=Stripe",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

### Retrieve Simplified

Get simplified brand data (domain, title, colors, logos, backdrops).

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/retrieve-simplified?domain=stripe.com",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

### Retrieve by ISIN

Get brand information using an ISIN (International Securities Identification Number).

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/retrieve-by-isin?isin=US0378331005",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

### Transaction Identifier

Identify brand from transaction information.

**Pricing:** $0.03

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/brand-dev/v1/brand/transaction_identifier?transaction_info=Stripe+Payment",
  "method": "GET",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

## When to Use

- **Brand Personalization**: Auto-populate apps with company logos, colors, and branding
- **Sales Intelligence**: Enrich leads with company brand assets
- **Design Research**: Analyze competitor design systems and typography
- **Compliance**: Classify companies into industry codes
- **Lead Scoring**: Use brand data for B2B intelligence

## Best Practices

1. **Use Simplified Endpoint**: For quick enrichment, use `/retrieve-simplified` for faster responses
2. **Max Speed Mode**: Use `maxSpeed=true` for faster responses with less comprehensive data
3. **Preview Screenshots**: Use `prioritize=speed` for quick previews, `quality` for final captures
4. **Timeout Handling**: Set appropriate timeouts for complex pages (up to 5 minutes)
5. **For errors** — See @skills/polymer-pay-api-errors/SKILL.md for complete error code reference and troubleshooting


