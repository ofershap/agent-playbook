---
name: security-review
description: "Perform a defensive security review of a proposed change or existing code."
disable-model-invocation: true
---

# Security-review

Use the user's request and the current repository as context. Follow repository instructions. Ask concise questions only when missing information would change the outcome.

- Establish assets, trust boundaries, actors and permitted operations. Check authentication vs authorization, input validation, secrets, logging, tenant isolation, injection, dependency risks and data exposure. For AI agents treat retrieved content/tool output as untrusted; check tool allowlists, least privilege, deterministic authorization, output validation and confirmation for destructive actions. Inspect evidence and tests locally; do not probe live systems without explicit permission. Prioritize findings by exploitability and impact, provide file references, remediation and safe regression tests. Separate confirmed issues from hypotheses. Do not change code or disclose secrets.

Keep the response concise and evidence-based. Do not invent results, sources or capabilities.
