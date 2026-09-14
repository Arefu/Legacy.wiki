# PushActiveCharIsTransformed

Pushes whether the active character is currently in a transformed state (see `SetCharacterTransformation`).

## Syntax

```cpp
PushActiveCharIsTransformed()
```

## Remarks

Pushes a boolean onto the VM stack.

Pushes whether the active character is currently in a transformed state (see `SetCharacterTransformation`).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x7E        // Step -> BytecodeVM_PushActiveCharIsTransformed
```

## See Also

- [SetCharacterTransformation](../character/set-character-transformation.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
