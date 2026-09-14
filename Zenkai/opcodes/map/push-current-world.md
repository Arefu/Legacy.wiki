# PushCurrentWorld

Pushes the world id of the map the player is currently on.

## Syntax

```cpp
PushCurrentWorld()
```

## Remarks

Pushes the current world/zone id onto the VM stack.

Pushes the world id of the map the player is currently on.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x08        // Step -> BytecodeVM_PushCurrentWorld
```

## See Also

- [PushCurrentArea](../map/push-current-area.md)
- [PushCurrentVariant](../map/push-current-variant.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
