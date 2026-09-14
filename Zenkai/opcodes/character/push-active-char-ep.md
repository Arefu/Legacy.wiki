# PushActiveCharEP

Pushes current EP of the active character.

## Syntax

```cpp
PushActiveCharEP()
```

## Remarks

Pushes the active character's current EP (energy/ki points) onto the VM stack.

Pushes current EP of the active character.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x0F        // Step -> BytecodeVM_PushActiveCharEP
```

## See Also

- [PushActiveCharMaxEP](../character/push-active-char-max-ep.md)
- [StackGetCharEP](../character/stack-get-char-ep.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
