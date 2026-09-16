# sub_800A3A2

**LOW CONFIDENCE.** Pops 2, builds a 20-byte command with vtable `0x802521C`.

## Syntax

```cpp
sub_800A3A2(charIdx, value)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**value**  
`Integer`  
Popped first — stored directly, and also as `value - 8` in a second payload word.

## Remarks

**LOW CONFIDENCE.** Pops 2, builds a 20-byte command with vtable `0x802521C`. Storing both `value` and `value - 8` suggests a range or an offset pair (e.g. a start/end position 8 units apart). Purpose unknown.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(value)
0x02, 0x89        // Step -> sub_800A3A2
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
