# PushActiveCharMaxHP

Pushes max HP of the active character.

## Syntax

```cpp
PushActiveCharMaxHP()
```

## Remarks

Pushes the active character's max HP onto the VM stack.

Pushes max HP of the active character.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x0E        // Step -> BytecodeVM_PushActiveCharMaxHP
```

## See Also

- [PushActiveCharHP](../character/push-active-char-hp.md)
- [StackGetCharMaxHP](../character/stack-get-char-max-hp.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
