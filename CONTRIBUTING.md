# Contributing to Agent Playbook

Keep skills small, portable and focused on one engineering outcome.

1. Describe the real problem and the expected result.
2. Add or update `skills/<name>/SKILL.md` with a descriptive name and description.
3. Make approval boundaries, evidence requirements and failure behavior explicit.
4. Do not introduce tool-specific features unless clearly documented. Do not include secrets, proprietary code or internal examples.
5. Run `bash tests/install-test.sh` and document any manual agent test.

Open a pull request explaining the change, why it matters and how it was tested. Avoid unsupported claims about agent reliability, security or performance.
