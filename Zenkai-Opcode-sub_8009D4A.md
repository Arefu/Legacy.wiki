# sub_8009D4A

**LOW CONFIDENCE.** Pops 3 values, resolves an entity by character index, builds a command via `sub_8026620(0, {x,y})`, and enqueues it.

## Syntax

```cpp
sub_8009D4A(charIdx, y, x)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — the entity to command, resolved via `Entity_GetByCharIndex`.

**y**  
`Integer`  
Popped second.

**x**  
`Integer`  
Popped first.

## Remarks

**LOW CONFIDENCE.** Pops 3 values, resolves an entity by character index, builds a command via `sub_8026620(0, {x,y})`, and enqueues it. Argument shape (x,y pair + target char) suggests a move-to-position or face-toward-position command, but `sub_8026620`'s behavior wasn't traced, so treat as a hypothesis.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(y)
0x00, N           // PushByte(x)
0x02, 0x35        // Step -> sub_8009D4A
```

## See Also

- [MoveEntityToPosition](Zenkai-Opcode-MoveEntityToPosition)
- [SetEntityFacing](Zenkai-Opcode-SetEntityFacing)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
