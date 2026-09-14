# PushActiveCharNameUpper

Uppercase variant of `PushActiveCharName`, for `%s` interpolation contexts that want all-caps (e.g.

## Syntax

```cpp
PushActiveCharNameUpper()
```

## Remarks

Pushes the active character's display name, uppercased onto the VM stack.

Uppercase variant of `PushActiveCharName`, for `%s` interpolation contexts that want all-caps (e.g. shouted dialog).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x4B        // Step -> BytecodeVM_PushActiveCharNameUpper
```

## See Also

- [PushActiveCharName](../character/push-active-char-name.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
