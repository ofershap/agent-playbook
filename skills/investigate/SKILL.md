---
name: investigate
description: "Investigate a bug or production incident without changing code."
disable-model-invocation: true
---

# Investigate

Use the user's request and the current repository as context. Follow repository instructions. Ask concise questions only when missing information would change the outcome.

- Read the report, repo instructions, relevant code, tests, recent commits and available logs. Establish the expected vs actual behavior, scope, and timeline. Trace the full request path and identify likely failure points. Reproduce safely with a minimal test or local fixture where possible. Rank hypotheses by evidence; distinguish observations from inference. Never query production or access sensitive logs without authorization. Do not change files or deploy. Return evidence with file/line references, a reproduction or reason it is blocked, root cause or confidence-ranked hypotheses, and the next verification step.

Keep the response concise and evidence-based. Do not invent results, sources or capabilities.
