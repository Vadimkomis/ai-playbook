# Check event order with TLC

Start with a risk you can state as a rule. In [Workflow.tla](../assets/Workflow.tla)
only the current save may finish the active operation. The companion
[Workflow.cfg](../assets/Workflow.cfg) bounds the run to two submissions.

Read `Init` for the starting values and `Next` for one possible step.
`/\` means AND, `\/` means OR, and `\E` chooses an eligible value.
`phase` is the value before the step and `phase'` is the value after it.
`UNCHANGED` carries a value forward.

- `issued` represents the latest ID. `pending` includes cancelled operations
  whose callbacks can still arrive. Each request completes at most once.
- `Complete` explores success and failure in either order. Its ID guard maps
  to the reducer guard in [the type examples](types.md).
- `TypeOK` checks domains, `ActivePending` checks the active request exists
  and `NoStaleAcceptance` watches for acceptance of an obsolete callback.
- `BoundReached` allows a self-loop only where the submission limit prevents
  progress. Keep deadlock checking enabled. This example checks safety and
  omits payloads, durable writes, real time and eventual completion.

## Run and challenge the example

From the skill directory, use Java and a trusted local TLC tools jar.
The shell helper uses POSIX sh. The Java command works independently.

```sh
export TLA2TOOLS_JAR=/absolute/path/to/tla2tools.jar
sh scripts/verify-model.sh
# Equivalent direct invocation
java -cp "$TLA2TOOLS_JAR" tlc2.TLC -workers 1 -config assets/Workflow.cfg assets/Workflow.tla
```

Expect 17 distinct states with TLC 1.7.4. In a temporary copy of both files
remove only `/\ id = issued` from the IF condition. Run
`sh scripts/verify-model.sh /absolute/path/to/copy/Workflow.tla`.
Expect a violation of `NoStaleAcceptance`. Review, submit A, cancel A,
submit B, then complete A. The broken handler leaves saving while B is pending.
Replay this order in an application test and assert B stays active.

## Adapt to a project

Keep the model and matching config together in the project's model directory.
Match the module name to the filename. Map each action to a real event and
owner. Choose small finite domains that still expose the race. Split actions
where callbacks can intervene. Model timers as events or bounded ticks.
Define independent invariants from requirements. For progress claims, specify
a temporal property and justify any fairness assumptions separately.

Run TLC again after transition changes. Record the version, bounds, properties,
distinct states, completion status and any counterexample. On failure compare
the trace with the implementation before changing either. If tools are missing
or exploration stops early, report the check as incomplete. A passing finite
model leaves implementation, persistence and platform behavior to app tests.
