# Compare skill versions

Keep the task, tools, model, effort and time limit fixed. Vary the skill.
The software development cases work with a previous checkout, the current
checkout and a control with no skill. Each uses the same user task.

## Prepare a comparison

Run these examples from the repository root in one shell. Use the **same
renderer from the current checkout** throughout. Pin the earlier revision
so you can repeat the comparison. For the original XP version use
`95bc20f`. To test another change, substitute the relevant revision.

```sh
trial=$(mktemp -d)
mkdir "$trial/previous"
git archive 95bc20f skills | tar -xf - -C "$trial/previous"
case_id=software-development-plan
./evals/render_case.sh "$case_id" "$trial/previous" > "$trial/previous.md"
./evals/render_case.sh "$case_id" . > "$trial/current.md"
./evals/render_case.sh "$case_id" --no-skill > "$trial/control.md"
```

The previous version mentions two reference files and a separate review
skill. The renderer includes these when the selected instructions refer to
them. The control omits all skill text. This compares supplied instructions.
It does not measure automatic skill selection.

## Run a coding case

Use a fresh copy of the fixture for each attempt. The TypeScript examples
require Node with native TypeScript support. The Ruby example needs Minitest.
For example, to prepare a run with the current instructions, use the following.

```sh
case_id=software-development-expiry
run=$(mktemp -d)
cp -R "evals/fixtures/$case_id" "$run/project"
./evals/render_case.sh "$case_id" . "$run/project" > "$run/prompt.md"
```

For the other conditions, replace `.` with `"$trial/previous"` or
`--no-skill` and choose a fresh `run` directory. Paste the prompt into a
fresh session isolated from this repository, installed skills and previous
answers. Give it only the copied project. Keep the condition labels, checks
and [scorecard](scorecard.md) away from the agent.

After the agent finishes, review its diff and run the check from this
repository. Use a disposable environment for candidate code.

```sh
diff -ru "evals/fixtures/$case_id" "$run/project"
./evals/check_result.sh "$case_id" "$run/project"
```

A diff returns 1 when files differ. The checker runs the project's tests and
separate checks that the agent has not seen. Inspect the public signature
and changes to tests separately. The Node runner executes the TypeScript
without type checking it.

| Case | Starting point | What to assess |
| --- | --- | --- |
| `software-development-plan` | Prompt only | Ambiguous expiry policy and a concrete acceptance example |
| `software-development-expiry` | Failing TypeScript example | Owner isolation, time boundaries, ordering and tests |
| `software-development-refactor` | Passing TypeScript examples | Equivalent results across 700 combinations and clearer code |
| `software-development-review` | Failing Ruby example | A targeted repair that binds search values and preserves the model |

The old case name `fix-loop-critical-only` remains a command-line alias for
`software-development-review`. The review case now tests the same task under
each development policy. It no longer grades a separate reviewer.

## Compare results

Shuffle the conditions and score without labels. Start with three fresh
attempts per condition. Report passes per task, regressions, false claims and
active review minutes. Keep waiting time and cost separate. Record a timeout
as a failed attempt and report infrastructure errors separately. Use small
samples to identify the next experiment. Reserve fresh tasks for deciding
whether to keep a change.

## Other skills

`chatter-start` takes no fixture. For `mikado-pricing`, initialise the copied
fixture with its pre-commit hook enabled.

```sh
run=$(mktemp -d)
cp -R evals/fixtures/mikado-pricing "$run/project"
git -C "$run/project" init -q -b main
git -C "$run/project" config core.hooksPath .githooks
git -C "$run/project" add -A
git -C "$run/project" commit -qm "Fixture baseline"
./evals/render_case.sh mikado-pricing . "$run/project" > "$run/prompt.md"
```

After the run, check every commit in a temporary export. Set `branch` to the
branch the agent created.

```sh
for c in $(git -C "$run/project" rev-list --reverse "main..$branch"); do
  snapshot=$(mktemp -d)
  git -C "$run/project" archive "$c" | tar -xf - -C "$snapshot"
  "$snapshot/bin/check" || printf 'Failing commit %s\n' "$c"
done
```
