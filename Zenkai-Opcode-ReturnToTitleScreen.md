# ReturnToTitleScreen

No arguments.

## Syntax

```cpp
ReturnToTitleScreen()
```

## Remarks

No arguments. Ends the current session and returns to the title screen — use with care, this is a hard exit from whatever cutscene/map state is active.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x61        // Step -> BytecodeVM_ReturnToTitleScreen
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
