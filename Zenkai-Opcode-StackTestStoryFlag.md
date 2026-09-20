# StackTestStoryFlag

Pops a flag id and pushes whether that global story flag is set. This is the flag storage the in-game Quest Log actually reads — see the Quest Log page for the full quest table.

**RENAMED 2026-09-19** (was `StackTestQuestFlag`). The old name suggested a link to `SetPartyMemberFlag`/`StackTestPartyMemberFlag`, which is a completely different, unrelated flag storage despite the similar old names. This opcode and `StackTestStoryFlagNot`/`SetStoryFlag`/`ClearStoryFlag` (19/20/27/28) are the real story/quest-progress flags, stored in a flat bit array at `g_PartyState+0x180`.

## Syntax

```cpp
StackTestStoryFlag(flagId)
```

## Parameters

**flagId**  
`Integer`  
Story flag id.

## Remarks

Pushes a boolean onto the VM stack.

Pops a flag id and pushes whether that global story flag is set.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(flagId)
0x02, 0x13        // Step -> BytecodeVM_StackTestStoryFlag
```

## See Also

- [StackTestStoryFlagNot](Zenkai-Opcode-StackTestStoryFlagNot)
- [SetStoryFlag](Zenkai-Opcode-SetStoryFlag)
- [SetPartyMemberFlag](Zenkai-Opcode-SetPartyMemberFlag) — a different, unrelated flag system despite the similar old name

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
