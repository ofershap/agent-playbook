---
name: test-plan
description: "Define an executable validation strategy and acceptance tests before coding."
disable-model-invocation: true
---

# Test-plan

Use the user's request and the current repository as context. Follow repository instructions. Ask concise questions only when missing information would change the outcome.

- Read requirements and existing test conventions. Map each acceptance criterion to a test, including negative and boundary cases. Prefer unit tests for deterministic logic, integration tests for contracts/dependencies, and selective end-to-end tests for real flows. Include concurrency, isolation, retries, idempotency or evaluation datasets if applicable. Distinguish mocks from real infrastructure; specify required fixtures, dependencies and safe environments. Define expected outputs and measurable pass criteria. Do not modify files unless explicitly asked to write tests; ask before needing external resources. Return a prioritized test matrix, commands and gaps.

Keep the response concise and evidence-based. Do not invent results, sources or capabilities.
