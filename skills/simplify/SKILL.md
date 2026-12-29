---
name: simplify
description: "Identify unnecessary complexity and recommend a smaller design or implementation."
disable-model-invocation: true
---

# Simplify

Use the user's request and the current repository as context. Follow repository instructions. Ask concise questions only when missing information would change the outcome.

- Identify the actual problem, current needs, invariants and expected scale. Review abstractions, services, dependencies, layers, configuration and duplicate logic. Ask whether a native feature, existing pattern, or simpler boundary solves the need. Compare current vs proposed complexity, risk, maintenance and migration cost; preserve important security, reliability and performance guarantees. Separate immediate simplifications from optional future work. Do not edit files unless explicitly asked and approved. Return the highest-value simplifications with evidence, trade-offs and a minimal migration/test plan.

Keep the response concise and evidence-based. Do not invent results, sources or capabilities.
