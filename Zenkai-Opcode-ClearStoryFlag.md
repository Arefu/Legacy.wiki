# ClearStoryFlag

Pops a value and calls `BytecodeVM_ClearFlag_Raw(&g_PartyState, val)` — clears a global story flag. Sibling of `SetStoryFlag`.

**RENAMED 2026-09-19** (was `StackClearPartyFlag`) — see [SetStoryFlag](Zenkai-Opcode-SetStoryFlag) for why.

## Syntax

```cpp
ClearStoryFlag(flagId)
```

## Parameters

**flagId**  
`Integer`  
Story flag id, popped from the stack.

## Remarks

Pops a value and calls `BytecodeVM_ClearFlag_Raw(&g_PartyState, val)` — clears a global story flag.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(flagId)
0x02, 0x1C        // Step -> BytecodeVM_ClearStoryFlag
```

## See Also

- [SetStoryFlag](Zenkai-Opcode-SetStoryFlag)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
