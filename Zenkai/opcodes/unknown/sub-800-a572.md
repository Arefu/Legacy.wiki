# sub_800A572

**LOW CONFIDENCE.** Pops 1, builds an entity command with vtable `0x8024DD0` and no payload.

## Syntax

```cpp
sub_800A572(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Popped — resolved via `Entity_GetByCharIndex`.

## Remarks

**LOW CONFIDENCE.** Pops 1, builds an entity command with vtable `0x8024DD0` and no payload. Purpose unknown.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x5F        // Step -> sub_800A572
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
