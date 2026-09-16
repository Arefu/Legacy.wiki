# StopAllAudio

No arguments.

## Syntax

```cpp
StopAllAudio()
```

## Remarks

No arguments. Stops every currently-playing sound effect.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x30        // Step -> BytecodeVM_StopAllAudio
```

## See Also

- [StopAudio](Zenkai-Opcode-StopAudio)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
