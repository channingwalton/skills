# software-development

Use this skill when the agent writes or changes production code and its tests.
For a change you want to write yourself, use [pair-programming](../pair-programming/README.md).
Standalone scripts, CI and deployment work are outside this skill's scope.

The [instructions](SKILL.md) describe the qualities of the change and the
evidence needed to trust it. The agent chooses how to work within the project's
rules. It can use TDD, explore a design first or start by reproducing a bug.
The skill has no mandatory companion skills.

## What to expect

- **Judgement.** The agent investigates what the system does. You decide
  between materially different behaviours and designs that would be costly
  to reverse.
- **Design.** Small pure functions and immutable values express domain rules.
  Types protect invariants. The application coordinates effects and adapters
  handle I/O. Existing conventions matter.
- **Evidence.** The agent identifies a plausible mistake and chooses a check
  that would reveal it. It distinguishes what the design guarantees from what
  it has observed in the running system.
- **Review.** The agent checks affected callers, failure paths and who can
  observe the result. It follows the project's review requirements, seeks
  independent review for consequential risks and reports outstanding gaps.
  Commits and pushes need authorisation.

## Example

Suppose you ask for a change to a booking system. A cancellation must return
a reserved seat exactly once, even when two requests overlap.

A pure transition can make repeated cancellation of the same booking a no-op.
A property test can check that applying cancellation twice produces the same
state and seat count as applying it once. Two workers might still read the
same reservation before either writes its result. An integration test can
exercise that interleaving against the actual persistence layer.

Each check covers a different claim. The agent can explore a model if the
ordering matters to the design. A project that requires modelling or a
specific review procedure keeps those requirements in its own instructions.

## Try it

- “Add a CSV export for the transactions the signed-in user can see.”
- “Fix the duplicate booking cancellation and show me what detects it.”
- “Simplify the discount calculation without changing its public behaviour.”

See [installation](../../README.md#install) and the
[comparison cases](../../evals/README.md).
