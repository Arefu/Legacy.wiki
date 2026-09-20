# EntityStopMovement

**LOW CONFIDENCE.** Pops 1, builds an entity command with vtable `0x8024BF0` and both payload words zeroed.

## Syntax

```cpp
EntityStopMovement(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Popped — resolved via `Entity_GetByCharIndex`.

## Remarks

**LOW CONFIDENCE.** Pops 1, builds an entity command with vtable `0x8024BF0` and both payload words zeroed. Zero-argument sibling of `sub_800A526` (same vtable, 2 args) — candidate is stopping/resetting entity movement, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x5D        // Step -> EntityStopMovement
```

## See Also

- [EntitySetVelocity](Zenkai-Opcode-EntitySetVelocity)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
