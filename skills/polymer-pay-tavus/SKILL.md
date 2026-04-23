---
name: polymer-pay-tavus
description: 'USE THIS SKILL WHEN: the user wants to create conversational video experiences
  with AI replicas, generate personalized video messages, or build real-time video
  interfaces. Tavus provides AI-powered video generation.'
endpoints:
- path: /v2/personas
  method: GET
  price: $0.01
  description: List available personas
- path: /v2/conversations
  method: POST
  price: $0.02
  description: Start video conversation
metadata:
  polymer-pay-skill:
    emoji: 🎥
    requires:
      env:
      - POLYMER_PAY_API_KEY
      primaryEnv: POLYMER_PAY_API_KEY
registries: {}
provider: orthogonal
---

# Tavus

Tavus APIs allow you to create a Conversational Video Interface (CVI), an end-to-end pipeline for building real-time video conversations with an AI replica through the Polymer Pay proxy. Each replica is integrated with a persona that enables it to see, hear, and respond like a human. No API key needed — payment is handled automatically.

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

Base URL: `https://pay.polymerlabs.org/proxy/https/x402.orth.sh/tavus`

To get an Polymer Pay API key, sign up at **https://my.pay.polymerlabs.org/dashboard/api-keys**.

## Common Operations

### List Personas

Get a list of all available personas.

**Pricing:** $0.01

```json
{
  "method": "GET",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/tavus/v2/personas",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  }
}
```

**Response:** JSON with list of available personas and their details.

### Create Conversation

Start a real-time video conversation with an AI replica.

**Pricing:** $0.02

```json
{
  "method": "POST",
  "url": "https://pay.polymerlabs.org/proxy/https/x402.orth.sh/tavus/v2/conversations",
  "headers": {
    "Content-Type": "application/json",
    "x-polymer-pay-api-key": "{{POLYMER_PAY_API_KEY}}"
  },
  "body": {
    "persona_id": "p1b06420cfdc"
  }
}
```

**Response:** JSON with conversation details and connection information.

## When to Use

- **AI video** — User wants to create AI-powered video conversations
- **Personalized video** — User needs personalized video messages
- **Real-time video** — User wants to build real-time video interfaces

## Best Practices

- **List personas first** — Get available personas to choose the right one
- **Use correct persona_id** — Provide the persona_id from the list endpoint
- **Understand pricing** — Conversations are billed per use
- **For errors** — See @skills/polymer-pay-api-errors/SKILL.md for complete error code reference and troubleshooting
