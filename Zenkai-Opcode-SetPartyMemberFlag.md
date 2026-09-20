# SetPartyMemberFlag

Write counterpart to `StackTestPartyMemberFlag`. Pops TWO values (a two-part key) and calls `PartyState_SetMemberFlag(&g_PartyState, a, b)`.

**RENAMED 2026-09-19** (was `SetQuestFlag` — despite that name, this does NOT feed the in-game Quest Log; see the Quest Log page). **ARITY CORRECTED**: confirmed via disasm (`BytecodeVM_SetPartyMemberFlag`, `0x800AFA0`) this pops two values, not one.

Uses a completely different storage from the story-flag opcodes (19/20/27/28): a two-part `(a, b)` key looked up by brute-force scan through `g_PartyMemberFlagCategories` (68 entries) into a separate bit region at `g_PartyState+0x231`. One confirmed real use: `Map_LoadInternal` calls the equivalent set-function with `(zone, area)` on every map load — so at least part of what this tracks is "have you visited this zone/area", nothing about individual party members despite the name.

## Syntax

```cpp
SetPartyMemberFlag(a, b)
```

## Parameters

**a**  
`Integer`  
First key part, pushed first (deeper on the stack).

**b**  
`Integer`  
Second key part, pushed last (top of stack).

## Remarks

Sets a two-part-key flag — the write counterpart to `StackTestPartyMemberFlag`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(a)
0x00, N           // PushByte(b)
0x02, 0x80        // Step -> BytecodeVM_SetPartyMemberFlag
```

## See Also

- [StackTestPartyMemberFlag](Zenkai-Opcode-StackTestPartyMemberFlag)
- [StackTestStoryFlag](Zenkai-Opcode-StackTestStoryFlag) — a different, unrelated flag system despite the similar old name

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
