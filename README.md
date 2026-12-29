<p align="center">
  <img src="assets/prompt-enrichment-logo.svg" width="132" height="132" alt="Agent Playbook: a short prompt becomes an enriched prompt" />
</p>

<h1 align="center">Agent Playbook | Prompt Enrichment for AI Coding Agents</h1>

<p align="center"><strong>Write naturally. Let your coding agent fill in the engineering gaps.</strong></p>
<p align="center">Open-source adaptive prompt enrichment for Cursor and Claude Code. One skill, optional automatic rules, no separate runtime.</p>
<p align="center">
  <a href="#quick-start"><img src="https://img.shields.io/badge/Install-22c55e?style=for-the-badge" alt="Install Agent Playbook" /></a>
  <a href="#examples"><img src="https://img.shields.io/badge/Examples-8b5cf6?style=for-the-badge" alt="See prompt enrichment examples" /></a>
  <a href="https://github.com/ofershap/agent-playbook/stargazers"><img src="https://img.shields.io/github/stars/ofershap/agent-playbook?style=social" alt="GitHub stars" /></a>
  <a href="https://github.com/ofershap/agent-playbook/actions/workflows/ci.yml"><img src="https://github.com/ofershap/agent-playbook/actions/workflows/ci.yml/badge.svg" alt="Installer CI" /></a>
  <img src="https://img.shields.io/badge/Cursor-Rules%20%26%20Skills-111111?logo=cursor" alt="Cursor rules and skills" />
  <img src="https://img.shields.io/badge/Claude_Code-Rules%20%26%20Skills-D97757?logo=claude" alt="Claude Code rules and skills" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="MIT license" /></a>
</p>

## Why I built this

When working with coding agents, I naturally write short instructions: investigate the issue, compare alternatives, implement the fix, show me the diff. I don't want to memorize twelve commands or remember every engineering consideration in every prompt.

The recurring gap in my own work was not asking for research or alternatives. It was what happens after I say **build it**: does the agent preserve the plan, reuse existing flows and actually prove the user experience works? Agent Playbook targets that gap.

## What is Agent Playbook?

Agent Playbook is a portable prompt enrichment skill and optional adaptive rules for AI-assisted software development. It is not a prompt interceptor, IDE extension, separate LLM or security enforcement layer.

| Mode | How it works |
| --- | --- |
| **Automatic (optional)** | Write normal requests. The rule guides the agent to add relevant engineering checks while working. Simple tasks stay simple. |
| **Preview** | Use `/enrich` to see a better prompt before deciding whether to run it. No implementation occurs in this mode. |

```text
Your request → Understand intent and stage → Add relevant missing checks
                         ↓
           Preview or work within approved scope
```

The rule is intentionally compact. It is always in context when enabled, even for simple tasks. If your project rules already cover these practices, skip the automatic rule or use only the missing guidance. Existing project instructions and tool permissions still apply.

## Quick start

Requires Git and Bash (macOS, Linux, WSL). Inspect the installer before running it.

```bash
git clone https://github.com/ofershap/agent-playbook.git
cd agent-playbook
bash install.sh --auto --project /path/to/your/project
```

Open a new agent session in your project and write normally. Use `/enrich` whenever you want an explicit prompt preview instead.

For personal installation across projects:

```bash
bash install.sh --auto
```

This installs the skill for both tools, and a personal rule for Claude Code. For Cursor, copy the contents of [rules/auto.md](rules/auto.md) into **Cursor Settings → Rules → User Rules** (append to your existing rules rather than replacing them). The script does not write Cursor's global settings. On macOS, `pbcopy < rules/auto.md` copies the text.

For preview-only or selected tools:

```bash
bash install.sh
bash install.sh --target claude --auto
bash install.sh --target cursor --auto --project /path/to/your/project
bash install.sh --dry-run --auto
```

## Examples

These examples illustrate intended behavior, not measured model outputs.

| What you write | What the agent should add when useful |
| --- | --- |
| Investigate why users report duplicate payments. | Timeline, recent changes, available logs, hypotheses, evidence, idempotency. Do not edit before the cause is understood. |
| Consider alternatives and advise a winning solution. | Read the code, research existing options, compare relevant trade-offs and recommend a practical option. |
| Implement the recommended solution, add logs, run tests and show the diff. | Preserve scope, add relevant regression tests, use structured logs without sensitive data, report checks and show the diff. |
| Rename a variable. | Nothing unnecessary. |

**A before/after example from real follow-up feedback**

The following is an anonymized reconstruction of a real interaction, not a recorded output of this skill. After approving a search feature with keyboard navigation, the developer said:

> Build it.

The agent implemented it, but the developer had to ask whether the full flow was tested, then reported problems with the empty state and keyboard navigation.

An enriched instruction would be:

> Implement the agreed search flow using existing components. Keep the diff minimal. Done when empty results, multiple results, loading and error states, and the agreed arrow-key navigation work in the actual UI. Run the relevant regression tests and exercise the real flow. Report what you verified and what you could not verify.

This is the behavior we want to validate, not proof that the rule produces it.

**Preview example**

```text
/enrich Build a rate limiter for our API.
```

A useful enriched prompt would ask the agent to inspect the existing API and limits, compare suitable implementations, identify the identity used for limiting, account for concurrency and failure behavior, and propose relevant tests before implementation. It should not assume Redis or introduce new infrastructure without justification.

## Installation details

| Scope | Cursor | Claude Code |
| --- | --- | --- |
| Personal skill | `~/.cursor/skills/enrich/` | `~/.claude/skills/enrich/` |
| Project skill | `.cursor/skills/enrich/` | `.claude/skills/enrich/` |
| Project auto rule | `.cursor/rules/agent-playbook.mdc` | `.claude/rules/agent-playbook.md` |
| Personal auto rule | Paste into User Rules | `~/.claude/rules/agent-playbook.md` |

The Claude personal path honors `CLAUDE_CONFIG_DIR` if configured. The installer copies local files and checksum markers, preserves custom files and does not send code to a server. Normal agent data handling still applies. Some Cursor versions also discover Claude skills; install one target if duplicates appear.

### Update and migration

```bash
git pull
bash install.sh --update --auto
```

Use the same target and project options as your first installation. Updates only replace unchanged copies managed by the installer. Existing custom files are preserved. Installing an exactly matching unmarked file records it as managed, without changing its content.

Earlier versions installed 12 separate skills. They are no longer part of the default playbook. The installer does not delete existing skills. If you installed the original version, you can remove the old managed skill folders you no longer use after reviewing them. For reference, the [original command collection](https://github.com/ofershap/agent-playbook/tree/a31d9dfd591729c967f36655628fb59503a1ce4e) remains in Git history.

To turn off automatic mode, remove only the installed Agent Playbook rule (or its text in Cursor User Rules). To uninstall preview mode, remove only the installed enrich skill folder. Preserve any local edits.

## How we evaluate this

Adoption first, optimization second. The goal is better outcomes with less effort, not longer prompts. See [evaluation cases](evals/cases.md) for a proposed comparison with ordinary prompts using the same model. The cases include recurring, anonymized follow-up corrections from actual development sessions. We have installer tests, not evidence of model-quality improvements yet. Use the [results template](evals/results-template.md) to compare ordinary project rules with the optional enrichment rule; track corrective follow-ups, real flow checks, rework and tokens. Preview may add friction, especially if your agent already has a good Plan mode.

```bash
bash tests/install-test.sh
```

Tests cover installation, repeat runs, dry-run, auto rules, updates, identical-file adoption and conflict preservation in temporary directories. They do not launch Cursor or Claude Code.

## FAQ

**Does this rewrite every prompt before it reaches the model?** No. Automatic mode uses native rule instructions to guide model behavior. Preview mode generates an enriched prompt for review.

**Will it ask for approval every time?** No. Clear authorized tasks can proceed. Material uncertainty or unapproved consequential changes should trigger a focused question or plan.

**Does it add another AI service or API key?** No. It runs within the coding agent you already use. The extra context can still consume tokens.

**Does it guarantee correctness or security?** No. Model compliance varies; use real tests, project controls and review.

## Related projects

- [AI Context Kit](https://github.com/ofershap/ai-context-kit) · Measure and manage context cost.
- [PR Rulebook](https://github.com/ofershap/pr-rulebook) · Recover team review conventions from merged PRs.
- [AI PR Reviewer](https://github.com/ofershap/ai-pr-reviewer) · Automated PR review.
- [Vibe Guard](https://github.com/ofershap/vibe-guard) · Security guidance for AI-assisted coding.

## References

- [Cursor Agent Skills](https://cursor.com/changelog/2-4)
- [Claude Code Skills](https://code.claude.com/docs/en/skills)
- [Claude Code Rules](https://code.claude.com/docs/en/memory)

## Contributing

Share a concrete prompt, the missing engineering concern and evidence of a better outcome. See [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md).

## Author

[![Made by ofershap](https://gitshow.dev/api/card/ofershap)](https://gitshow.dev/ofershap)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=flat&logo=linkedin&logoColor=white)](https://linkedin.com/in/ofershap)

## License

[MIT](LICENSE) © Ofer Shapira.
