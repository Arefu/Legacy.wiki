# ResetNonActiveSprites

No arguments.

## Syntax

```cpp
ResetNonActiveSprites()
```

## Remarks

No arguments. Resets the sprite state of every character except the currently active one — likely cleanup after a menu/transformation sequence.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x74        // Step -> BytecodeVM_ResetNonActiveSprites
```

## See Also

- [SetActiveCharacter](../character/set-active-character.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
