# SetActiveCharacterNoReset

Like `SetActiveCharacter`, but skips whatever reset step the plain version performs — use when switching the active character mid-sequence without wanting side effects (e.g.

## Syntax

```cpp
SetActiveCharacterNoReset(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index to make active.

## Remarks

Like `SetActiveCharacter`, but skips whatever reset step the plain version performs — use when switching the active character mid-sequence without wanting side effects (e.g. resetting a UI cursor or animation state).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x73        // Step -> BytecodeVM_SetActiveCharacterNoReset
```

## See Also

- [SetActiveCharacter](../character/set-active-character.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
