---
name: review
description: "Review a diff or implementation independently against requirements."
disable-model-invocation: true
---

# Review

Use the user's request and the current repository as context. Follow repository instructions. Ask concise questions only when missing information would change the outcome.

- Inspect the actual diff, relevant context, requirements and tests rather than relying on the author summary. Check correctness, regressions, security, permission and tenant boundaries, concurrency, error handling, timeouts, resource use, logging, maintainability and unnecessary complexity. Use a separate review subagent if available and authorized; otherwise explicitly perform a fresh review yourself. Report only actionable findings with severity, evidence, file/line references, impact and a suggested fix. Distinguish verified issues from questions. Do not edit, approve or merge unless asked. State review scope and tests not run.

Keep the response concise and evidence-based. Do not invent results, sources or capabilities.
