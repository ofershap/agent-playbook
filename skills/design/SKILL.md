---
name: design
description: "Design a practical architecture or change plan before implementation."
disable-model-invocation: true
---

# Design

Use the user's request and the current repository as context. Follow repository instructions. Ask concise questions only when missing information would change the outcome.

- Read the requirements, existing architecture, interfaces and constraints. Ask only material unanswered questions; otherwise state assumptions. Start with the simplest design that satisfies actual scale and use cases. Describe components, responsibilities, data flow, contracts, state and dependencies; include a small text or Mermaid diagram when helpful. Consider authorization, tenant boundaries, failure behavior, observability, idempotency and rollout where relevant. Evaluate alternatives and avoid speculative abstractions. Define acceptance criteria, test strategy, milestones and explicit non-goals. Do not modify files. Return the design and wait for approval.

Keep the response concise and evidence-based. Do not invent results, sources or capabilities.
