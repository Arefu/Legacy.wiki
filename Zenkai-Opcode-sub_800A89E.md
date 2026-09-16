# sub_800A89E

**LOW CONFIDENCE.** Identical to `sub_800A850` except it calls `sub_80063E0(args, unk_3001100, 0)` — the `0` suggests this is the "clear" half of that set/clear pair.

## Syntax

```cpp
sub_800A89E(p1, p2, p3, p4)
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

**LOW CONFIDENCE.** Identical to `sub_800A850` except it calls `sub_80063E0(args, unk_3001100, 0)` — the `0` suggests this is the "clear" half of that set/clear pair.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(p1)
0x00, N           // PushByte(p2)
0x00, N           // PushByte(p3)
0x00, N           // PushByte(p4)
0x02, 0x76        // Step -> sub_800A89E
```

## See Also

- [sub_800A850](Zenkai-Opcode-sub_800A850)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
