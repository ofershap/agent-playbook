---
name: alternatives
description: "Compare implementation options and recommend the simplest viable approach."
disable-model-invocation: true
---

# Alternatives

Use the user's request and the current repository as context. Follow repository instructions. Ask concise questions only when missing information would change the outcome.

- Define acceptance criteria and non-negotiable constraints. Generate at least two genuinely different options, including the smallest viable solution or reuse when applicable; include doing nothing if reasonable. Compare complexity, correctness, security, scalability, latency, cost, maintainability, time and reversibility as relevant. Separate facts from assumptions. Explain trade-offs, what would change the recommendation, and why rejected options lose. Do not implement. Return a concise comparison and recommendation, including a migration or rollback path when needed.

Keep the response concise and evidence-based. Do not invent results, sources or capabilities.
