# sub_800A044

**LOW CONFIDENCE.** Pops 2, builds an entity command with vtable `unk_8024878` and one payload word, enqueues it.

## Syntax

```cpp
sub_800A044(charIdx, value)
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
0x02, 0x3A        // Step -> sub_800A044
```

## See Also

- [SetEntityAnimation](Zenkai-Opcode-SetEntityAnimation)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
