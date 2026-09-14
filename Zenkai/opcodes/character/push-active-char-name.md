# PushActiveCharName

Pushes the active character's name for use as a `%s` substitution — see the dialog interpolation example below, which is a real ROM usage of this exact opcode.

## Syntax

```cpp
PushActiveCharName()
```

## Remarks

Pushes the active character's display name onto the VM stack.

Pushes the active character's name for use as a `%s` substitution — see the dialog interpolation example below, which is a real ROM usage of this exact opcode.

## Examples

From the YAJIROBE "Senzu Bean gift" dialog entry (see `DBZKit/Dialog_Format.md`) — a mode-3 interpolated text entry whose embedded script supplies the `%s` in `"YAJIROBE: What's up, %s? ..."`:

**ROM Address:** `0x083B5FB4`

```cpp
0x02, 0x0C        // Step -> PushActiveCharName
0x11              // END (this is the dialog entry's inline script, not a standalone Zenkai script)
```

## See Also

- [PushActiveCharNameUpper](../character/push-active-char-name-upper.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
