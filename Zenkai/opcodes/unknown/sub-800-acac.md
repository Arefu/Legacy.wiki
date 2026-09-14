# sub_800ACAC

**LOW CONFIDENCE.** Sibling of `sub_800AC5C`: pops 2 (each adjusted by -3), same spawn factory `sub_8012A68` but a different lookup table (`unk_83B5CE8`).

## Syntax

```cpp
sub_800ACAC(tileY, tileX)
```

## Parameters

**tileY**  
`Integer`  
Popped first, then decremented by 3.

**tileX**  
`Integer`  
Popped second, then decremented by 3.

## Remarks

**LOW CONFIDENCE.** Sibling of `sub_800AC5C`: pops 2 (each adjusted by -3), same spawn factory `sub_8012A68` but a different lookup table (`unk_83B5CE8`). The different offset/table suggests a different entity class of the same "tile-indexed spawn" family.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(tileY)
0x00, N           // PushByte(tileX)
0x02, 0x66        // Step -> sub_800ACAC
```

## See Also

- [sub_800AC5C](../unknown/sub-800-ac5-c.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
