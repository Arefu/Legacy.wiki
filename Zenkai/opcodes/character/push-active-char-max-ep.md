# PushActiveCharMaxEP

Pushes max EP of the active character.

## Syntax

```cpp
PushActiveCharMaxEP()
```

## Remarks

Pushes the active character's max EP onto the VM stack.

Pushes max EP of the active character.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x10        // Step -> BytecodeVM_PushActiveCharMaxEP
```

## See Also

- [PushActiveCharEP](../character/push-active-char-ep.md)
- [StackGetCharMaxEP](../character/stack-get-char-max-ep.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
