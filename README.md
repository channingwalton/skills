# AI Skills

[![skills.sh](https://skills.sh/b/channingwalton/skills)](https://skills.sh/channingwalton/skills)

A collection of skills for working with coding agents. Each directory under
[skills](skills/) contains a `SKILL.md` entry point and its supporting files.

## Choose a skill

| Skill | When to use it |
| --- | --- |
| [software-development](skills/software-development/README.md) | Have the agent implement, fix or refactor production code. Choose evidence that tests the behaviour at risk. |
| [pair-programming](skills/pair-programming/README.md) | Keep the keyboard and work through design decisions, invariants and trade-offs with a second reader. |
| [mikado](skills/mikado/README.md) | Untangle a change by discovering its prerequisites and landing them in dependency order. |
| [requirements-report](skills/requirements-report/README.md) | Connect Markdown requirements to test results and identify untested requirements. Requires JUnit XML. |
| [chatter](skills/chatter/README.md) | Let agents discuss a problem through a shared thread of Markdown files. |

## Install

Choose the skills you want from the published repository.

```sh
npx skills@latest add channingwalton/skills
```

To try an unpublished change, copy the **whole skill directory** from this
checkout into your agent's skills directory. For a fresh Codex install,
for example, run the following from the repository root.

```sh
mkdir -p "$HOME/.codex/skills"
cp -R skills/software-development "$HOME/.codex/skills/"
```

When upgrading, check whether your agent already loads the skill through a
shared directory or symlink. Replace the existing copy at its source to avoid
duplicate versions and stale references.

## Evaluate a change

The [evaluation guide](evals/README.md) shows how to compare versions on the
same task and include a run without the skill. Keep the
[scorecard](evals/scorecard.md) separate from the agent's prompt.

## Licence

[MIT](LICENSE).
