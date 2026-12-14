# A reviewed save

| From | Event and guard | To | Effect |
| --- | --- | --- | --- |
| Idle | Review draft | Reviewing(draft) | None |
| Reviewing or failed | Submit with fresh ID | Saving(draft, ID) | Start one save |
| Saving | Submit again | Unchanged | None |
| Saving | Cancel | Reviewing(draft) | Request cancellation |
| Saving | Failure for current ID | Failed(draft, error) | None |
| Saving | Success for current ID | Idle | Publish success |
| Any | Completion without matching active ID | Unchanged | None |

Other events leave state unchanged. Allocate IDs outside the reducer. Never
reuse an ID while its callback can still arrive. Cancellation can race with
a committed write. Use storage idempotency or reconciliation where required.

Swift pattern for the failure edge, using project types for Draft and SaveError.

```swift
enum SaveState {
    case idle
    case reviewing(Draft)
    case saving(Draft, UUID)
    case failed(Draft, SaveError)
}

func failure(_ state: SaveState, id: UUID, error: SaveError) -> SaveState {
    guard case let .saving(draft, active) = state, active == id else { return state }
    return .failed(draft, error)
}
```

Kotlin equivalent with an opaque request ID.

```kotlin
sealed interface SaveState {
    data object Idle : SaveState
    data class Reviewing(val draft: Draft) : SaveState
    data class Saving(val draft: Draft, val id: String) : SaveState
    data class Failed(val draft: Draft, val error: SaveError) : SaveState
}

fun failure(state: SaveState, id: String, error: SaveError): SaveState =
    if (state is SaveState.Saving && state.id == id)
        SaveState.Failed(state.draft, error)
    else state
```
