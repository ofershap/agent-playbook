# Agent Playbook

**Engineering workflows for AI coding agents.**

A small, reusable collection of skills for Cursor and Claude Code. Make the agent do the research, expose trade-offs, test its work, and leave engineering judgment with you.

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
- [Claude Code Skills documentation](https://code.claude.com/docs/en/skills)

Built for practical engineering judgment, with AI as a collaborator.
