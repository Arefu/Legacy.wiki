# EntitySetVelocity

**LOW CONFIDENCE.** Pops 3, builds an entity command with vtable `0x8024BF0` (same vtable as `sub_800A49A`) and 2 payload words.

## Syntax

```cpp
EntitySetVelocity(charIdx, y, x)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**y**  
`Integer`  
Popped second.

**x**  
`Integer`  
Popped first.

## Remarks

**LOW CONFIDENCE.** Pops 3, builds an entity command with vtable `0x8024BF0` (same vtable as `sub_800A49A`) and 2 payload words. Candidate: setting an entity's velocity, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(y)
0x00, N           // PushByte(x)
0x02, 0x5E        // Step -> EntitySetVelocity
```

## See Also

- [EntityStopMovement](Zenkai-Opcode-EntityStopMovement)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
