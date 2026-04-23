---
name: polymer-pay-sixtyfour
description: Build custom research agents to enrich people and company data with real-time
  signals. Find emails, phones, and company details.
endpoints:
- path: /enrich-company
  method: POST
  price: $0.10
  description: Enrich company data
- path: /enrich-lead
  method: POST
  price: $0.10
  description: Enrich lead data
- path: /find-phone
  method: POST
  price: $0.30
  description: Find phone number
- path: /find-email
  method: POST
  price: Dynamic
  description: Find email address
metadata:
  polymer-pay-skill: 🔐
  requires.env: POLYMER_PAY_API_KEY
  requires.primaryEnv: POLYMER_PAY_API_KEY
registries: {}
provider: orthogonal
---

# Sixtyfour

Build custom research agents to enrich people and company data, and surface real-time signals with a simple API call. Find emails, phone numbers, and company details using AI-powered research agents.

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

Base URL: `https://pay.polymerlabs.org/proxy/https/x402.orth.sh/sixtyfour`

To get an Polymer Pay API key, sign up at **https://my.pay.polymerlabs.org/dashboard/api-keys**.

## Common Operations

### Enrich Company

Enrich company data with additional information and find associated people.

**Pricing:** $0.10

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/sixtyfour/enrich-company",
  "method": "POST",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "target_company": {"domain": "stripe.com"},
    "struct": {"description": "string", "technologies": "array"},
    "find_people": true,
    "people_focus_prompt": "Find engineering leaders"
  }
}
```

### Enrich Lead

Enrich lead information with additional details.

**Pricing:** $0.10

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/sixtyfour/enrich-lead",
  "method": "POST",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "lead_info": {"email": "user@company.com"},
    "struct": {"name": "string", "title": "string", "company": "string"}
  }
}
```

### Find Phone

Discover phone numbers for leads using AI.

**Pricing:** $0.30

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/sixtyfour/find-phone",
  "method": "POST",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "lead": {"name": "John Doe", "company": "Google", "email": "john@google.com"}
  }
}
```

### Find Email

Find email address for a lead.

**Pricing:** Dynamic

```json
{
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/sixtyfour/find-email",
  "method": "POST",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "lead": {"name": "John Doe", "company": "Google"},
    "mode": "PROFESSIONAL"
  }
}
```

## When to Use

- **Lead Enrichment**: Enrich leads with contact info and company data
- **Company Research**: Get company details and technologies
- **Contact Discovery**: Find phone numbers and emails for prospects
- **Sales Intelligence**: Build enriched lead lists

## Best Practices

1. **Provide Multiple Inputs**: More input data improves match accuracy
2. **Use Focus Prompts**: Guide research with specific prompts
3. **Select Mode**: Choose PROFESSIONAL vs PERSONAL for email finding
4. **For errors** — See @skills/polymer-pay-api-errors/SKILL.md for complete error code reference and troubleshooting
