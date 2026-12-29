---
name: implement
description: "Implement an explicitly approved change with minimal scope and tests."
disable-model-invocation: true
---

# Implement

Use the user's request and the current repository as context. Follow repository instructions. Ask concise questions only when missing information would change the outcome.

- Read the approved plan and repo instructions. If scope or acceptance criteria are missing, propose a plan and wait for explicit approval before editing. Inspect the working tree; preserve unrelated user changes. Write or update focused tests first where practical, demonstrate failure for a bug fix when feasible, then implement the smallest correct solution. Follow existing conventions; add structured logs without secrets and keep errors actionable. Do not add dependencies, perform destructive actions, deploy, push, or change public interfaces without authorization. Run relevant tests, lint/type checks and review the diff. Return files changed, test commands/results, limitations, and remaining risks. Never claim tests passed if not run.

Keep the response concise and evidence-based. Do not invent results, sources or capabilities.
