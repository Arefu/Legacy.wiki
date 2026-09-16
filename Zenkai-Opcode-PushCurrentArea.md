# PushCurrentArea

Pushes the area id (sub-zone within the current world) the player is currently on.

## Syntax

```cpp
PushCurrentArea()
```

## Remarks

Pushes the current area id onto the VM stack.

Pushes the area id (sub-zone within the current world) the player is currently on.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x09        // Step -> BytecodeVM_PushCurrentArea
```

## See Also

- [PushCurrentWorld](Zenkai-Opcode-PushCurrentWorld)
- [PushCurrentVariant](Zenkai-Opcode-PushCurrentVariant)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
