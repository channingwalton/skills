---
name: software-development
description: Implement, fix or refactor application or library code and its tests. Use for production behaviour, domain design and changes across layers. Excludes standalone tooling, CI and deployment work.
---

# Software development

Deliver the requested behaviour in a change the developer can understand, verify and safely extend. Choose how to work within the project's rules. Keep the change small enough to review as one decision, or split it by observable behaviour.

## Intent and judgement

Identify the rule being changed, what must remain true and a plausible way to get it wrong. Resolve questions about the existing system from evidence. Involve the developer when interpretations lead to different behaviour or a design choice would be costly to reverse. Decide routine details yourself.

When correctness depends on timing or coordination, ask what each participant knows and what could change before it acts. Look for a sequence of events that would force a different design. Prefer a design that eliminates the failure by construction.

## Design preferences

- Compose domain rules from small, pure functions over immutable values. Give each function one recognisable purpose. Keep a decision together when splitting it would hide the rule.
- Give distinct concepts distinct types. Validate external data at the boundary. Use sum types for alternatives, records for related facts and exhaustive matching for decisions. Make invalid states unrepresentable where practical. Represent expected failures explicitly.
- For stateful behaviour, consider a pure transition from state and event to new state and requested effects. Keep mutation local to a clear owner. Treat completion, cancellation and failure as events when their order matters.
- Keep dependencies pointing towards the domain. Let the application coordinate work and adapters perform I/O. Keep transport, storage and framework types out of domain rules. Introduce a layer or interface when it separates responsibilities that can change independently.
- Respect established boundaries and language idioms. Improve the code in scope without imposing a new architecture on neighbouring code.

## Evidence

Derive expected results from the requirement or an independent reference. Identify what the types already guarantee. Add or update tests for changed behaviour. Choose the simplest checks that distinguish the intended behaviour from a plausible mistake.

| Question | Useful evidence |
| --- | --- |
| What should happen in this particular case? | A focused unit test, including a boundary or failure case where relevant. |
| What law holds across inputs or operation sequences? | Property-based tests with meaningful generators, shrinking and an independent law or simple reference model. |
| Do the actual parts agree? | An integration or contract test through the real caller and dependency. Exercise the running product for claims about what a user sees. |
| Does a rule hold across a sequence of events? | Exercise the orderings that could break it, including delayed results, retries and recovery where relevant. Check the observable outcome. |

For a bug, demonstrate the failure on the old behaviour and success on the fix where feasible. For a refactor, check observable equivalence. Confirm the relevant checks actually ran. Never weaken a requirement or test to make a change pass.

Challenge assumptions shared by the implementation and its tests. If a design relies on the environment ruling out a failure, check that assumption at the boundary or state it as an open risk. Distinguish evidence about the design from evidence about the running system.

## Review and completion

Review the final diff in context. Check affected callers, who can observe the result and what happens on failure. For migrations and rollouts, check the first run against existing data. Look for a case where the tests could pass while the requirement fails.

Use the review process requested by the developer or required by the project. Seek independent review when a mistake would be costly and hard to detect. If fixes keep exposing similar defects, identify the shared rule and test it across the class of cases. Recheck the final version after repairs.

Run the relevant project checks. Resolve regressions and critical findings within scope or report them as blockers. Summarise the change, consequential decisions, evidence and remaining uncertainty. Mark unobserved runtime behaviour as unverified. Preserve unrelated work. Commit or push only when authorised.
