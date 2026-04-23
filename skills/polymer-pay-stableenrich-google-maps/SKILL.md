---
name: polymer-pay-stableenrich-google-maps
description: 'USE THIS SKILL WHEN: the user wants to search for businesses and places
  by text query or location, get place details, ratings, reviews, and contact information
  via StableEnrich.'
endpoints:
- path: /api/google-maps/text-search/full
  method: POST
  price: $0.08
  description: Search places by text (full details)
- path: /api/google-maps/text-search/partial
  method: POST
  price: $0.02
  description: Search places by text (basic info)
- path: /api/google-maps/nearby-search/full
  method: POST
  price: $0.08
  description: Search nearby (full details)
- path: /api/google-maps/nearby-search/partial
  method: POST
  price: $0.02
  description: Search nearby (basic info)
- path: /api/google-maps/place-details/full
  method: GET
  price: $0.05
  description: Get place details by ID
- path: /api/google-maps/place-details/partial
  method: GET
  price: $0.02
  description: Get basic place details
metadata:
  polymer-pay-skill:
    emoji: 🗺️
    requires:
      env:
      - POLYMER_PAY_API_KEY
      primaryEnv: POLYMER_PAY_API_KEY
registries: {}
provider: stableenrich
---

# Google Maps (StableEnrich)

Google Maps API provides place search, nearby search, and place details through the Polymer Pay proxy via StableEnrich. Search for businesses, restaurants, or services by location, get ratings, reviews, contact info, and opening hours.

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

**Base URL:** `https://pay.polymerlabs.org/proxy/https/stableenrich.dev`

## Common Operations

### Text Search (Full)

Search for places using a text query with full field details (includes ratings, reviews, contact info, and atmosphere data).

**Pricing:** $0.08

```json
{
  "method": "POST",
  "url": "https://pay.polymerlabs.org/proxy/https/stableenrich.dev/api/google-maps/text-search/full",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "textQuery": "coffee shops in San Francisco",
    "maxResultCount": 5
  }
}
```

**Response:** Array of place objects with name, address, phone, website, rating, review count, opening hours, and Google Maps place ID.

### Text Search (Partial)

Search for places using a text query with partial field details (basic info only, lower cost).

**Pricing:** $0.02

```json
{
  "method": "POST",
  "url": "https://pay.polymerlabs.org/proxy/https/stableenrich.dev/api/google-maps/text-search/partial",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "textQuery": "coffee shops in San Francisco",
    "maxResultCount": 5
  }
}
```

### Nearby Search (Full)

Search for places near a geographic location with full details.

**Pricing:** $0.08

```json
{
  "method": "POST",
  "url": "https://pay.polymerlabs.org/proxy/https/stableenrich.dev/api/google-maps/nearby-search/full",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "locationRestriction": {
      "circle": {
        "center": { "latitude": 37.7749, "longitude": -122.4194 },
        "radius": 1000
      }
    },
    "maxResultCount": 5
  }
}
```

### Nearby Search (Partial)

Search for places near a geographic location with partial details.

**Pricing:** $0.02

```json
{
  "method": "POST",
  "url": "https://pay.polymerlabs.org/proxy/https/stableenrich.dev/api/google-maps/nearby-search/partial",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "locationRestriction": {
      "circle": {
        "center": { "latitude": 37.7749, "longitude": -122.4194 },
        "radius": 1000
      }
    },
    "maxResultCount": 5
  }
}
```

### Place Details (Full)

Get full details for a specific place by ID.

**Pricing:** $0.05

```json
{
  "method": "GET",
  "url": "https://pay.polymerlabs.org/proxy/https/stableenrich.dev/api/google-maps/place-details/full?placeId=ChIJN1t_tDeuEmsRUsoyG83frY4",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

### Place Details (Partial)

Get partial details for a specific place by ID.

**Pricing:** $0.02

```json
{
  "method": "GET",
  "url": "https://pay.polymerlabs.org/proxy/https/stableenrich.dev/api/google-maps/place-details/partial?placeId=ChIJN1t_tDeuEmsRUsoyG83frY4",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

## When to Use

- **Local business search** — Find businesses, restaurants, services by location
- **Place research** — Get ratings, reviews, contact info for specific places
- **Lead enrichment** — Add business location and contact data
- **Opening hours** — Check if a business is open now
- **Atmosphere data** — Get vibe/atmosphere details for venues

## Best Practices

- **Use partial for listings** — Partial endpoints cost 60-75% less; use full only when you need complete details
- **Use excludeFields** — Reduce response size by omitting specific fields
- **Default exclusions** — Google Maps endpoints default to excluding "photos" - pass an empty array to include them
- **For errors** — See @skills/polymer-pay-api-errors/SKILL.md for complete error code reference and troubleshooting
