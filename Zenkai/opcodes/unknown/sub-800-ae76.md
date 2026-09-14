# sub_800AE76

**LOW CONFIDENCE.** Pops 2, builds an entity command with vtable `0x8025244` and 1 payload word.

## Syntax

```cpp
sub_800AE76(charIdx, value)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**value**  
`Integer`  
Popped first.

## Remarks

**LOW CONFIDENCE.** Pops 2, builds an entity command with vtable `0x8025244` and 1 payload word. Purpose unknown.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(value)
0x02, 0x70        // Step -> sub_800AE76
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
