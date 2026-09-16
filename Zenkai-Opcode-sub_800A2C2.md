# sub_800A2C2

**LOW CONFIDENCE.** Pops 4, builds a 36-byte command with vtable `0x8025528`.

## Syntax

```cpp
sub_800A2C2(charIdx, c, b, a)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**c**  
`Integer`  
Popped, becomes the primary payload word and is also right-shifted by 1 and divided by 256 for a secondary word.

**b**  
`Integer`  
Popped.

**a**  
`Integer`  
Popped.

## Remarks

**LOW CONFIDENCE.** Pops 4, builds a 36-byte command with vtable `0x8025528`. One argument is stored both directly and as `(arg >> 1) / 256` in a second field — a pattern consistent with deriving an angular speed from a duration/distance. Candidate: a timed rotation command, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(c)
0x00, N           // PushByte(b)
0x00, N           // PushByte(a)
0x02, 0x87        // Step -> sub_800A2C2
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
