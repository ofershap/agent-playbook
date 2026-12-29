---
name: validate
description: "Verify a completed change against its acceptance criteria and actual behavior."
disable-model-invocation: true
---

# Validate

Use the user's request and the current repository as context. Follow repository instructions. Ask concise questions only when missing information would change the outcome.

- Read the original request, approved design, diff and test plan independently. Map each acceptance criterion to evidence. Run relevant safe tests and inspect results; distinguish unit, integration and e2e coverage. Check regressions, user-visible behavior, edge cases, operational metrics and rollout/rollback readiness as applicable. For AI features compare quality, cost and latency against a baseline using representative examples. Do not deploy or alter production. Return a PASS/FAIL/BLOCKED table with evidence, commands, missing checks and recommended next step; never infer a pass from an unexecuted test.

Keep the response concise and evidence-based. Do not invent results, sources or capabilities.
