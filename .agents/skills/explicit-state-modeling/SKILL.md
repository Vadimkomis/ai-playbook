---
name: explicit-state-modeling
description: Design, audit, refactor or review stateful workflows with conflicting flags, nullable payloads, ordered events, retries, stale callbacks or races. Use for explicit state machines, reducers, TLA+ specifications and TLC model checking. Skip isolated display toggles and cosmetic edits.
---

# Explicit state modeling

## Find the workflow

For new behavior, start from acceptance scenarios. For existing behavior, trace
all writers, readers, persisted values and callbacks before changing code.
For an audit or plan, return findings and proposed transitions without editing.
For implementation, characterize current behavior with tests first. Separate
observed behavior from suspected bugs and agreed changes.

1. Identify the owner, initial state, events, payloads and terminal or reset paths.
   Enumerate reachable combinations of flags and nullable data. Give an event
   sequence for each suspected invalid combination and mark unconfirmed ones.
2. Pick the smallest representation. Keep independent toggles simple. Encode
   exclusive phases as a tagged union with required data in each case. Keep
   independent facts separate, such as entitlement during a purchase.
3. Write a transition table with source, event, guard, destination and effects.
   Decide how to handle invalid events, duplicates, cancellation, timeout,
   restart and stale results. Specify what survives a failure and retry.
4. When event order matters, use a deterministic reducer from state and event
   to next state and effect descriptions. Execute effects outside the reducer.
   Serialize updates, correlate results with unique operation IDs and feed
   completions back as events. Derive UI state from the same owner.
   See [Swift and Kotlin examples](references/types.md).
5. Use [TLA+ and TLC](references/tla.md) for requested formal checks or when
   concurrent operations, timing, retries or data integrity create meaningful
   ordering risks. Explain the choice. A simple exclusive picker needs only
   a type and tests.

## Implement and verify

Migrate all consumers, including navigation, background services and storage.
Preserve serialized formats or supply a tested migration. Remove superseded
flags once all readers use the new owner. Preserve unrelated behavior.

Test each legal edge and representative rejected edges. Drive effects with
controlled clocks and callbacks. Reproduce out-of-order completion, duplicate
submission, failure then retry, and restoration where applicable. Check visible
results and effect counts. Turn model counterexamples into regression tests.

When transitions change, update the project feature spec, transition tests,
model and configuration together where applicable. Report behavior changes,
remaining risks, application test results and model evidence separately.
