# sub_800A1B4

**LOW CONFIDENCE.** Pops 3, resolves two entities by character index, builds a command with vtable `0x80263DC` and the scaled duration.

## Syntax

```cpp
sub_800A1B4(duration, targetCharIdx, charIdx)
```

## Parameters

**duration**  
`Integer`  
Popped first — scaled by ×1966, the same constant as opcodes 96 and 99.

**targetCharIdx**  
`Integer`  
Popped second.

**charIdx**  
`Integer`  
Popped third (last) — the entity to command.

## Remarks

**LOW CONFIDENCE.** Pops 3, resolves two entities by character index, builds a command with vtable `0x80263DC` and the scaled duration. Same shape as `sub_800A158` (opcode 96) with a different vtable — candidate is the rotate/face-toward-entity sibling of that move-toward-entity command, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(duration)
0x00, N           // PushByte(targetCharIdx)
0x00, N           // PushByte(charIdx)
0x02, 0x8E        // Step -> sub_800A1B4
```

## See Also

- [sub_800A158](Zenkai-Opcode-sub_800A158)
- [sub_800A210](Zenkai-Opcode-sub_800A210)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
