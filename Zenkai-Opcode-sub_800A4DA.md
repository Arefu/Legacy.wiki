# sub_800A4DA

**LOW CONFIDENCE.** Pops 3, builds an entity command with vtable `0x8025230` and 2 payload words.

## Syntax

```cpp
sub_800A4DA(charIdx, b, a)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**b**  
`Integer`  
Popped second.

**a**  
`Integer`  
Popped first.

## Remarks

**LOW CONFIDENCE.** Pops 3, builds an entity command with vtable `0x8025230` and 2 payload words. Candidate: scale or tint, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(b)
0x00, N           // PushByte(a)
0x02, 0x64        // Step -> sub_800A4DA
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
