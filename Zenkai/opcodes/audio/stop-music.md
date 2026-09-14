# StopMusic

No arguments.

## Syntax

```cpp
StopMusic()
```

## Remarks

No arguments. Stops the currently playing music track without starting a new one.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x32        // Step -> BytecodeVM_StopMusic
```

## See Also

- [PlayMusic](../../Audio/PlayMusic.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
