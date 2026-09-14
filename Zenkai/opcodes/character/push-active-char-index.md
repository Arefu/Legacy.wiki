# PushActiveCharIndex

Pushes the roster index of whichever character is currently "active" (set by SetActiveCharacter).

## Syntax

```cpp
PushActiveCharIndex()
```

## Remarks

Pushes the active party character's index onto the VM stack.

Pushes the roster index of whichever character is currently "active" (set by SetActiveCharacter). Most character-scoped opcodes take an explicit char index argument instead of using this implicitly, so this is mainly for scripts that need to know who is active right now.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x0B        // Step -> BytecodeVM_PushActiveCharIndex
```

## See Also

- [SetActiveCharacter](../character/set-active-character.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
