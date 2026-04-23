---
name: polymer-pay-contactout
description: 'USE THIS SKILL WHEN: the user wants to find email addresses, phone numbers,
  and LinkedIn enrichment for sales and recruitment intelligence. Provides contact
  discovery via ContactOut through the Polymer Pay proxy.'
endpoints:
- path: /v1/email/enrich
  method: GET
  price: $0.33
  description: Enrich profile from email
- path: /v1/linkedin/enrich
  method: GET
  price: Dynamic
  description: Full profile from LinkedIn URL
- path: /v1/people/linkedin
  method: GET
  price: Dynamic
  description: Contact details from LinkedIn
- path: /v1/people/enrich
  method: POST
  price: $0.55
  description: Enrich with multiple data points
- path: /v1/people/linkedin/batch
  method: POST
  price: Dynamic
  description: Batch LinkedIn enrichment (up to 30)
- path: /v1/domain/enrich
  method: POST
  price: Dynamic
  description: Company info from domains
- path: /v1/people/count
  method: POST
  price: $0.00
  description: Count matching profiles
metadata:
  polymer-pay-skill:
    emoji: 📧
    requires:
      env:
      - POLYMER_PAY_API_KEY
    primaryEnv: POLYMER_PAY_API_KEY
registries: {}
provider: orthogonal
---

# ContactOut

ContactOut provides sales and recruitment intelligence with email finding, phone number lookup, LinkedIn enrichment, and decision maker discovery through the Polymer Pay proxy.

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

**Base URL:** `https://pay.polymerlabs.org/proxy/https/x402.orth.sh/contactout`

## Common Operations

### Enrich Email

Get profile details from an email address.

**Pricing:** $0.33

```json
{
  "method": "GET",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/contactout/v1/email/enrich?email=john@example.com&include=work_email",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

**Response:** Profile data including name, job title, company, and contact info.

### Enrich LinkedIn Profile

Get full profile details from a LinkedIn URL.

**Pricing:** Dynamic

```json
{
  "method": "GET",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/contactout/v1/linkedin/enrich?profile=https://linkedin.com/in/johndoe",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

**Response:** Full profile with email, phone, work history, education, and skills.

### Enrich Person

Enrich a person using multiple data points.

**Pricing:** $0.55

```json
{
  "method": "POST",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/contactout/v1/people/enrich",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "full_name": "John Doe",
    "email": "john@example.com",
    "linkedin_url": "https://linkedin.com/in/johndoe",
    "company": "Acme Inc",
    "include": ["work_email", "personal_email", "phone"]
  }
}
```

### Enrich Domain

Get company information from domain names.

**Pricing:** Dynamic

```json
{
  "method": "POST",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/contactout/v1/domain/enrich",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "domains": ["stripe.com", "google.com"]
  }
}
```

### Count Matching Profiles

Count profiles matching search criteria (free).

**Pricing:** $0.00

```json
{
  "method": "POST",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/contactout/v1/people/count",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "job_title": ["Software Engineer"],
    "company": ["Google"],
    "location": ["San Francisco"]
  }
}
```

## When to Use

- **Email discovery** — Find email addresses from names or LinkedIn profiles
- **LinkedIn enrichment** — Get full profile data including contact info from LinkedIn URLs
- **Sales prospecting** — Find decision makers and their contact information
- **Recruitment sourcing** — Discover candidates with specific job titles and skills
- **Company research** — Enrich company data from domain names
- **Batch processing** — Process up to 30 LinkedIn profiles at once

## Best Practices

- **Start with count** — Use /v1/people/count (free) to estimate results before enriching
- **Provide multiple identifiers** — Include name, email, LinkedIn for better match rates
- **Use batch endpoints** — Process multiple profiles efficiently with batch operations
- **Specify include fields** — Request only needed data (work_email, personal_email, phone)
- **Validate results** — Contact data accuracy varies; validate before outreach
- **For errors** — See @skills/polymer-pay-api-errors/SKILL.md for complete error code reference and troubleshooting
