# sub_800AC5C

**LOW CONFIDENCE.** Pops 2 (each adjusted by -1, suggesting 1-based tile coordinates from the map format), spawns an entity via `sub_8012A68` against lookup table `dword_83B5CA8`.

## Syntax

```cpp
sub_800AC5C(tileY, tileX)
```

## Parameters

**tileY**  
`Integer`  
Popped first, then decremented by 1.

**tileX**  
`Integer`  
Popped second, then decremented by 1.

## Remarks

**LOW CONFIDENCE.** Pops 2 (each adjusted by -1, suggesting 1-based tile coordinates from the map format), spawns an entity via `sub_8012A68` against lookup table `dword_83B5CA8`. Candidate: a tile-indexed decoration spawn. Sibling of `sub_800ACAC` (same factory function, different lookup table, different offset).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(tileY)
0x00, N           // PushByte(tileX)
0x02, 0x65        // Step -> sub_800AC5C
```

## See Also

- [sub_800ACAC](../unknown/sub-800-acac.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
