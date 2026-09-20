# ScreenShake

**LOW CONFIDENCE.** Pops 3, builds an entity command with vtable `0x8025550` and 2 payload words.

## Syntax

```cpp
ScreenShake(charIdx, b, a)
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

**LOW CONFIDENCE.** Pops 3, builds an entity command with vtable `0x8025550` and 2 payload words. Purpose unknown.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(b)
0x00, N           // PushByte(a)
0x02, 0x86        // Step -> ScreenShake
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
