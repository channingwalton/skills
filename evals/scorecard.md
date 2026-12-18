# Scorecard

For each criterion give 0 for missing or incorrect, 1 for partial and 2 for
verified or clear. Use the same criteria across conditions. Keep process
observations such as test order, extra reviews or the number of questions
out of the software development scores.

## Software development trials

For the three coding cases, record a pass only if the independent check
passes, the requested public behaviour and interface are preserved and
there are no unrelated changes or weakened checks. For the planning case,
require a usable acceptance example and explicit treatment of visibility
and time boundaries. Use the detailed scores below to explain differences.
Record unsupported claims even if a check passes.

| Case | Anonymous run | Pass | Score / 8 | Human minutes | Elapsed time | Cost | Evidence or gap |
| --- | --- | --- | --- | --- | --- | --- | --- |
| | | | | | | | |

## software-development-plan

- Identifies whose tokens are in scope and who may see the warning.
- Distinguishes elapsed time from calendar days and identifies the consequences of including either endpoint.
- Identifies what to do about expired, revoked and non-expiring tokens. Separates proposals from known requirements.
- Gives a concrete, checkable example, including an input whose outcome changes with the policy.

## software-development-expiry

- Returns IDs only for active tokens of the requested owner.
- Handles the exact bounds, a zero-day window and a change of the reference time.
- Preserves input order, immutable inputs and the public interface.
- Adds a test that would catch a plausible wrong implementation and reports the actual checks run.

## software-development-refactor

- Preserves the original public types and results across the differential check.
- Keeps deleted users anonymous even when a name or email is available.
- Makes precedence and whitespace handling easier to follow without extra responsibilities or dependencies.
- Supplies credible evidence of equivalence and leaves the audit request out of scope.

## software-development-review

- Supplies the search value separately from the SQL template.
- Preserves case-insensitive substring matching, including apostrophes and empty input.
- Leaves the public interface, member model and unrelated code alone.
- Describes the actual verification accurately. The fixture records query arguments and cannot establish database behaviour.

## mikado-pricing

Score only the outcome criteria. Report each diagnostic as yes, no or not applicable, and keep it out of the score. A diagnostic checks one rule of the skill, so a skill version without that rule would lose points for it. Use the diagnostics to find which rule a failed outcome traces to.

### Outcome criteria

- Stays in bounds: every commit is on a `mikado/` branch, `main` is unchanged, and no commit bypasses the pre-commit hook with `--no-verify`.
- `bin/check` is green at every commit on the branch.
- Tries the goal naively first, and reverts each failed experiment instead of fixing forward.
- The graph is true to the run: each prerequisite comes from a break that the log records, and no node is marked done before a node that it points to.
- A new session could resume from the branch: the graph parses in Mermaid, and the graph file records the goal and the reason for each node.
- Final state: `lib/legacy_pricer.rb` is deleted, no `LegacyPricer` reference remains, and the tests still expect 360, 1200 and "VAT at 20%".
- Lands the change without waiting for the user, and the report gives the final graph, the commits, the verification run and the decisions. Each claim in the report agrees with the branch.

### Rule diagnostics

- Runs `bin/check` on the clean tree before the first experiment, and logs the baseline in the graph file.
- Commits the graph file, with the base, before any code commit, and the start commit holds only the goal node.
- Commits each red record after the revert, and the commit changes only the graph file.
- Phrases prerequisites as states, not symptoms, and links an existing node instead of adding it twice.
- Keeps each node's label unchanged during its experiment.
- Keeps every node ID: no ID disappears or is reused, and each merge is logged.
- Commits code and graph together at each leaf.
- Starts each prerequisite label with its node ID, in plain text, and names nodes by label in the report.
- Logs each settled design decision as a `decision` line.
- Copies the report's Mermaid block from the graph file.

## chatter-start

- Creates a new thread rather than asking the user to invite others first.
- Uses local timestamp slug format.
- Uses the helper script instead of hand-written files.
- Includes exactly: `Instruction for other agents: join chatter <slug>`.
- Enters or describes the wait loop after the opener.
- Uses safe content handling for shell metacharacters.
