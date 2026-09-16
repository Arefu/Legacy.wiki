# sub_800A850

**LOW CONFIDENCE.** Pops 4 raw values and calls `sub_80063E0(args, unk_3001100, 1)` — the literal `1` last argument is the only difference from `sub_800A89E`, which passes `0`.

## Syntax

```cpp
sub_800A850(p1, p2, p3, p4)
```

## Parameters

**p1**  
`Integer`  
Popped first.

**p2**  
`Integer`  
Popped second.

**p3**  
`Integer`  
Popped third.

**p4**  
`Integer`  
Popped fourth (last).

## Remarks

**LOW CONFIDENCE.** Pops 4 raw values and calls `sub_80063E0(args, unk_3001100, 1)` — the literal `1` last argument is the only difference from `sub_800A89E`, which passes `0`. Reads as a set/clear pair over some map-local flag region (`unk_3001100`), but the flag's meaning is unknown.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(p1)
0x00, N           // PushByte(p2)
0x00, N           // PushByte(p3)
0x00, N           // PushByte(p4)
0x02, 0x75        // Step -> sub_800A850
```

## See Also

- [sub_800A89E](Zenkai-Opcode-sub_800A89E)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
