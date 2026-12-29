# Contributing to Agent Playbook

Keep the interface simple: one enrichment skill and optional adaptive rules.

1. Share a real prompt and a concrete missing engineering consideration.
2. Explain what changed, when it applies, and when it should be skipped.
3. Add a case to evals/cases.md with expected behavior and unwanted additions.
4. Compare with an ordinary prompt where practical. Report both wins and losses, including token cost and user effort.
5. Keep the manual skill and auto rule consistent while preserving the preview-only boundary.
6. Run bash tests/install-test.sh and describe any live-agent testing.

Avoid unsupported claims. Do not publish proprietary code, secrets or private conversations.
