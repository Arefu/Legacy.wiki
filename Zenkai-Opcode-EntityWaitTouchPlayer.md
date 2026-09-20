# EntityWaitTouchPlayer

**LOW CONFIDENCE.** Pops 1, builds an entity command with vtable `unk_8025258` and no payload word, enqueues it.

## Syntax

```cpp
EntityWaitTouchPlayer(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Popped — resolved via `Entity_GetByCharIndex`.

## Remarks

**LOW CONFIDENCE.** Pops 1, builds an entity command with vtable `unk_8025258` and no payload word, enqueues it. No-argument sibling shape to `SetEntityAnimation` — candidate is stopping the current animation, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x3C        // Step -> EntityWaitTouchPlayer
```

## See Also

- [SetEntityAnimation](Zenkai-Opcode-SetEntityAnimation)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
