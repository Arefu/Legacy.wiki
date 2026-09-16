# sub_800A158

**LOW CONFIDENCE.** Pops 3, resolves two entities by character index, builds a command with vtable `0x8025514` and the scaled duration as a payload word.

## Syntax

```cpp
sub_800A158(duration, targetCharIdx, charIdx)
```

## Parameters

**duration**  
`Integer`  
Popped first — scaled by ×1966 (a frame/angle scaling constant seen again in opcode 99 and 142) before being stored.

**targetCharIdx**  
`Integer`  
Popped second.

**charIdx**  
`Integer`  
Popped third (last) — the entity to command.

## Remarks

**LOW CONFIDENCE.** Pops 3, resolves two entities by character index, builds a command with vtable `0x8025514` and the scaled duration as a payload word. Candidate: moving one entity toward another over the given duration, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(duration)
0x00, N           // PushByte(targetCharIdx)
0x00, N           // PushByte(charIdx)
0x02, 0x60        // Step -> sub_800A158
```

## See Also

- [sub_800A210](Zenkai-Opcode-sub_800A210)
- [sub_800A1B4](Zenkai-Opcode-sub_800A1B4)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
