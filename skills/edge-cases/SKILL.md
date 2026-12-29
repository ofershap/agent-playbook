---
name: edge-cases
description: "Identify failure modes, boundary cases and hidden assumptions in a design or change."
disable-model-invocation: true
---

# Edge-cases

Use the user's request and the current repository as context. Follow repository instructions. Ask concise questions only when missing information would change the outcome.

- Trace inputs, state changes, outputs and external dependencies. Check empty/malformed input, boundary values, concurrency, duplicate delivery, partial failures, timeouts, retries, rate limits, resource exhaustion, permissions, tenant isolation and unsafe side effects only where relevant. For AI systems also check prompt injection, invalid structured output, model changes, runaway loops and token budgets. For each relevant case state trigger, expected behavior, prevention or recovery, and a concrete test. Rank impact and likelihood; avoid padding with irrelevant cases. Do not modify code. Return prioritized edge cases and remaining assumptions.

Keep the response concise and evidence-based. Do not invent results, sources or capabilities.
