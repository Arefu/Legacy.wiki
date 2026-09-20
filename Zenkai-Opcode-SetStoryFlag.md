# SetStoryFlag

Pops a value and calls `BytecodeVM_SetFlag_Raw(&g_PartyState, val)` — sets a global story flag, the same bit array `StackTestStoryFlag` reads.

**RENAMED 2026-09-19** (was `StackSetPartyFlag`). The old name wrongly implied a link to `SetPartyMemberFlag`'s unrelated two-part-key flag system. This is the opcode that actually advances quests — see the Quest Log page. Any script anywhere (an NPC's dialogue, a trigger's action script, a map's entry script) can call this; there is no separate "quest" opcode.

## Syntax

```cpp
SetStoryFlag(flagId)
```

## Parameters

**flagId**  
`Integer`  
Story flag id, popped from the stack.

## Remarks

Pops a value and calls `BytecodeVM_SetFlag_Raw(&g_PartyState, val)` — sets a global story flag.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(flagId)
0x02, 0x1B        // Step -> BytecodeVM_SetStoryFlag
```

## See Also

- [ClearStoryFlag](Zenkai-Opcode-ClearStoryFlag)
- [StackTestStoryFlag](Zenkai-Opcode-StackTestStoryFlag)
- [SetPartyMemberFlag](Zenkai-Opcode-SetPartyMemberFlag) — a different, unrelated flag system despite the similar old name

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
