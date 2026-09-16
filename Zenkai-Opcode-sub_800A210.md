# sub_800A210

**LOW CONFIDENCE — the most complex unresolved opcode.** Pops 4 values and builds a 32-byte command struct with fixed constants `32`/`64` alongside the ×1966-scaled duration.

## Syntax

```cpp
sub_800A210(p1, p2, duration, charIdx)
```

## Parameters

**p1**  
`Integer`  
Popped first.

**p2**  
`Integer`  
Popped second.

**duration**  
`Integer`  
Popped third — scaled by ×1966, same constant as opcode 96/142.

**charIdx**  
`Integer`  
Popped fourth (last) — the entity to command.

## Remarks

**LOW CONFIDENCE — the most complex unresolved opcode.** Pops 4 values and builds a 32-byte command struct with fixed constants `32`/`64` alongside the ×1966-scaled duration. The complexity and the arc-like constant pattern suggest a curved/arcing movement command (e.g. a jump arc), but this is speculative — worth correlating against an in-game cutscene that visibly arcs an entity before relying on it.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(p1)
0x00, N           // PushByte(p2)
0x00, N           // PushByte(duration)
0x00, N           // PushByte(charIdx)
0x02, 0x63        // Step -> sub_800A210
```

## See Also

- [sub_800A158](Zenkai-Opcode-sub_800A158)
- [sub_800A1B4](Zenkai-Opcode-sub_800A1B4)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
