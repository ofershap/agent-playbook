<p align="center">
  <img src="assets/logo.svg" width="132" height="132" alt="Agent Playbook logo: an open engineering playbook with a three-step AI workflow and checkmark" />
</p>

<h1 align="center">Agent Playbook | AI Coding Agent Skills for Cursor &amp; Claude Code</h1>

<p align="center"><strong>Stop rewriting the same engineering prompts.</strong></p>

<p align="center">
  12 reusable Agent Skills for debugging, research, architecture, test planning, implementation, code review, security and validation. Give your AI coding agent a repeatable engineering workflow without giving up your judgment.
</p>

<p align="center">
  <a href="#quick-start"><img src="https://img.shields.io/badge/Install-22c55e?style=for-the-badge" alt="Install Agent Playbook" /></a>
  <a href="#the-playbook"><img src="https://img.shields.io/badge/12_Agent_Skills-6366f1?style=for-the-badge" alt="Browse 12 AI coding skills" /></a>
  <a href="#examples"><img src="https://img.shields.io/badge/Examples-8b5cf6?style=for-the-badge" alt="See engineering workflow examples" /></a>
</p>

<p align="center">
  <a href="https://github.com/ofershap/agent-playbook/stargazers"><img src="https://img.shields.io/github/stars/ofershap/agent-playbook?style=social" alt="GitHub stars" /></a>
  <a href="https://github.com/ofershap/agent-playbook/actions/workflows/ci.yml"><img src="https://github.com/ofershap/agent-playbook/actions/workflows/ci.yml/badge.svg" alt="Installer CI tests" /></a>
  <img src="https://img.shields.io/badge/Cursor-Agent_Skills-111111?logo=cursor" alt="Cursor Agent Skills" />
  <img src="https://img.shields.io/badge/Claude_Code-Agent_Skills-D97757?logo=claude" alt="Claude Code Agent Skills" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="MIT license" /></a>
  <a href="CONTRIBUTING.md"><img src="https://img.shields.io/badge/PRs-welcome-brightgreen.svg" alt="Contributions welcome" /></a>
</p>

---

## Why I built Agent Playbook

AI coding agents can move fast, but vague prompts often produce an implementation before the problem is understood. You then spend time explaining the same things: find the root cause, compare alternatives, consider edge cases, write tests, and review the result independently.

Agent Playbook turns those repeated instructions into reusable, task-specific engineering skills. It is not another AI model, framework, or autonomous coding platform. It is a lightweight set of workflows that run inside the tools you already use.

The goal is not more prompts or more process. It is to make good engineering habits available when you actually need them.

## What is Agent Playbook?

Agent Playbook is an open-source collection of 12 portable `SKILL.md` files for Cursor and Claude Code. Each skill has a clear purpose, a workflow, and an expected output. Planning and review skills are read-only by default; implementation requires an explicitly approved scope.

| Without a playbook | With Agent Playbook |
| --- | --- |
| Re-explain your preferred workflow in every conversation | Invoke a reusable slash command |
| Ask the agent to fix a bug based on a guess | Investigate and collect evidence before editing |
| Accept the first architecture it suggests | Compare trade-offs and challenge assumptions |
| Let the same agent mark its own work as complete | Review independently and validate against acceptance criteria |
| Load a long, always-on prompt into every task | Select only the skill needed for this task |

## How it works

```text
Understand → Research → Compare → Design
                                    ↓
Validate  ← Review   ← Implement ← Test plan
```

Use one skill for a small task, or combine several for a risky change. No new runtime, API key or subscription is required by the playbook itself; your existing coding agent handles model calls and tools.

## Quick start

Requires Git and Bash (macOS, Linux, or WSL). Clone the repository and inspect the installer before running it.

```bash
git clone https://github.com/ofershap/agent-playbook.git
cd agent-playbook
bash install.sh
```

This installs all 12 skills for both tools in your personal skills directories. Existing skills are never overwritten by default.

```bash
bash install.sh --target cursor
bash install.sh --target claude
bash install.sh --project /path/to/your/project --target both
bash install.sh --dry-run
```

Open or restart the agent session if the commands do not appear, then type `/` in chat and select the skill. In Cursor you can also attach a skill by name where supported. In Claude Code use `/skill-name` followed by the task. Skills are designed for explicit invocation. Tool permissions and approval prompts still apply.

## The playbook

| Command | What it does |
| --- | --- |
| [`/investigate`](skills/investigate/SKILL.md) | Investigate a bug or production incident without changing code. |
| [`/research`](skills/research/SKILL.md) | Research existing solutions and current best practices before making engineering decisions. |
| [`/alternatives`](skills/alternatives/SKILL.md) | Compare implementation options and recommend the simplest viable approach. |
| [`/design`](skills/design/SKILL.md) | Design a practical architecture or change plan before implementation. |
| [`/edge-cases`](skills/edge-cases/SKILL.md) | Identify failure modes, boundary cases and hidden assumptions in a design or change. |
| [`/test-plan`](skills/test-plan/SKILL.md) | Define an executable validation strategy and acceptance tests before coding. |
| [`/implement`](skills/implement/SKILL.md) | Implement an explicitly approved change with minimal scope and tests. |
| [`/review`](skills/review/SKILL.md) | Review a diff or implementation independently against requirements. |
| [`/security-review`](skills/security-review/SKILL.md) | Perform a defensive security review of a proposed change or existing code. |
| [`/validate`](skills/validate/SKILL.md) | Verify a completed change against its acceptance criteria and actual behavior. |
| [`/simplify`](skills/simplify/SKILL.md) | Identify unnecessary complexity and recommend a smaller design or implementation. |
| [`/challenge`](skills/challenge/SKILL.md) | Challenge assumptions, plans and recommendations with constructive engineering judgment. |

## Examples

**Debug a production issue**

```text
/investigate Users report duplicate notifications since yesterday.
/alternatives Compare fixes for the confirmed root cause.
/test-plan Cover duplicate delivery and concurrency.
/implement Implement the approved fix.
/review Review the diff for regressions.
/validate Check the original acceptance criteria.
```

**Design a new feature**

```text
/research Find existing rate-limiter solutions for our stack.
/design Propose a tenant-aware rate limiter with distributed Redis.
/challenge What assumptions could break this design?
/edge-cases Check concurrency, Redis failures and limits.
/test-plan Define acceptance tests.
/implement Implement the approved design.
/security-review Check tenant isolation and permissions.
/validate Verify behavior against the requirements.
```

You do not need to run every skill for every task. Use the smallest workflow that matches the risk and complexity. The skills are standalone; pass forward relevant conclusions when switching tasks or chats.

## Installation details

| Scope | Cursor | Claude Code |
| --- | --- | --- |
| Personal (default) | `~/.cursor/skills/` | `~/.claude/skills/` |
| Project | `.cursor/skills/` | `.claude/skills/` |

Each skill is a portable `SKILL.md` file. The installer copies it to the selected native directories, with a checksum marker to identify managed copies. Some Cursor versions also discover Claude skills; if both copies appear, choose one target or remove the duplicate managed copy manually. No agent settings, credentials, dependencies or project code are modified.

### Update

```bash
git pull
bash install.sh --update
```

Use the same target/project options as when installing. Updates replace only unmodified copies installed by this script. Custom or edited skills remain untouched; back them up and reconcile manually if needed. To uninstall, remove only the installed playbook skill folders you no longer need. Do not delete your whole skills directory.

### Test the installer

```bash
bash tests/install-test.sh
```

The tests use temporary directories, never your actual skills. They check both targets, project install, dry-run, repeat install, update and conflict preservation. They do not launch Cursor or Claude Code.

## Principles

- Evidence before assumptions. No invented research or test results.
- Use existing capabilities before building custom ones.
- Choose the smallest viable solution; scale when necessary.
- Separate planning from implementation and keep approval boundaries explicit.
- Verify behavior independently; a passing test suite is not proof of correctness.
- Use least privilege, tenant isolation and controlled side effects.

## References

- [Cursor Agent Skills](https://cursor.com/changelog/2-4)
## Frequently asked questions

### What are AI coding agent skills?

Agent Skills are reusable instructions stored in a `SKILL.md` file. Cursor and Claude Code can load them when you invoke a skill, so you do not need to rewrite a detailed prompt for each engineering task.

### Is Agent Playbook a Cursor extension or a Claude Code plugin?

Neither. It installs native Agent Skills in the relevant directories. You can use the same source skills in both tools; there is no separate extension or server.

### How is this different from AGENTS.md, CLAUDE.md or Cursor Rules?

Project instructions define conventions that apply across tasks. Agent Playbook defines specific workflows you invoke when needed, such as investigating a bug or reviewing a diff. Keep your existing project rules and use these skills alongside them.

### Can I use Agent Playbook for backend, frontend or AI engineering?

Yes. The workflows are language-agnostic and adapt to the project context. They include guidance on distributed systems, API contracts, tenant isolation, agent tool calling and AI evaluations only when relevant to the task.

### Is my code sent anywhere by the installer?

The Bash installer only copies local skill files. It does not send code to a server, read secrets, or change AI provider settings. When you invoke a skill, normal data handling and permissions of your chosen coding agent still apply.

### Does this guarantee correct or secure AI-generated code?

No. The skills guide the agent's work, but do not enforce permissions or guarantee correctness. Review the actual changes and test results. Agent behavior depends on the model, context and available tools.

## Related projects

- [AI Context Kit](https://github.com/ofershap/ai-context-kit) - measure and manage the token cost of agent context.
- [PR Rulebook](https://github.com/ofershap/pr-rulebook) - recover a team's actual review conventions from merged pull requests.
- [AI PR Reviewer](https://github.com/ofershap/ai-pr-reviewer) - automated PR review as a GitHub Action.
- [Vibe Guard](https://github.com/ofershap/vibe-guard) - security guidance for AI-assisted coding.

## Contributing

Have a better engineering workflow or a concrete failure case? Open an [issue](https://github.com/ofershap/agent-playbook/issues) or submit a pull request. See [CONTRIBUTING.md](CONTRIBUTING.md). For security reports, see [SECURITY.md](SECURITY.md).

If this playbook saves you time, a star helps other developers discover it.

## Author

[![Made by ofershap](https://gitshow.dev/api/card/ofershap)](https://gitshow.dev/ofershap)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=flat&logo=linkedin&logoColor=white)](https://linkedin.com/in/ofershap)
[![GitHub](https://img.shields.io/badge/GitHub-Follow-181717?style=flat&logo=github&logoColor=white)](https://github.com/ofershap)

## License

[MIT](LICENSE) © Ofer Shapira.
