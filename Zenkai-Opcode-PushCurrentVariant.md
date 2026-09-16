# PushCurrentVariant

Pushes the map variation index (used for maps with multiple layout states, e.g.

## Syntax

```cpp
PushCurrentVariant()
```

## Remarks

Pushes the current map variant id onto the VM stack.

Pushes the map variation index (used for maps with multiple layout states, e.g. before/after a story event).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x0A        // Step -> BytecodeVM_PushCurrentVariant
```

## See Also

- [PushCurrentWorld](Zenkai-Opcode-PushCurrentWorld)
- [PushCurrentArea](Zenkai-Opcode-PushCurrentArea)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
