# sub_800ACEA

**LOW CONFIDENCE.** Pops 4 raw values (no adjustment, no char-index resolution) and spawns an entity via `sub_8012B38`.

## Syntax

```cpp
sub_800ACEA(p1, p2, p3, p4)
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

**LOW CONFIDENCE.** Pops 4 raw values (no adjustment, no char-index resolution) and spawns an entity via `sub_8012B38`. Candidate: a generic 4-parameter custom map entity spawn (e.g. x, y, type, subtype), not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(p1)
0x00, N           // PushByte(p2)
0x00, N           // PushByte(p3)
0x00, N           // PushByte(p4)
0x02, 0x67        // Step -> sub_800ACEA
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
