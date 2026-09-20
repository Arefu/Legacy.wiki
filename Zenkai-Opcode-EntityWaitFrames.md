# EntityWaitFrames

**LOW CONFIDENCE.** Pops 2, builds an entity command with vtable `unk_8024878` and one payload word, enqueues it.

## Syntax

```cpp
EntityWaitFrames(charIdx, value)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**value**  
`Integer`  
Popped first — single payload word.

## Remarks

**LOW CONFIDENCE.** Pops 2, builds an entity command with vtable `unk_8024878` and one payload word, enqueues it. Sibling shape to `SetEntityFacing`/`SetEntityAnimation` — candidate is an animation-speed or animation-frame setter, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(value)
0x02, 0x3A        // Step -> EntityWaitFrames
```

## See Also

- [SetEntityAnimation](Zenkai-Opcode-SetEntityAnimation)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
