# sub_800AC00

**LOW CONFIDENCE.** No arguments.

## Syntax

```cpp
sub_800AC00()
```

## Remarks

Pushes a handle to the player entity (hypothesis) onto the VM stack.

**LOW CONFIDENCE.** No arguments. Calls `EntityList_FindByTypeAndIndex(list, type=16, null)` and pushes the result. Candidate: pushes the player entity handle, assuming entity type 16 is the player — not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x58        // Step -> sub_800AC00
```

## See Also

- [FindCharacterEntity](Zenkai-Opcode-FindCharacterEntity)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
