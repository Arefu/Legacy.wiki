# PlayAudioBlocking

Plays a sound effect and blocks script execution until it finishes — use when a cutscene beat must wait on a sound (e.g.

## Syntax

```cpp
PlayAudioBlocking(soundId)
```

## Parameters

**soundId**  
`Integer`  
Sound effect id.

## Remarks

Plays a sound effect and blocks script execution until it finishes — use when a cutscene beat must wait on a sound (e.g. a scouter beep before dialog continues).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(soundId)
0x02, 0x41        // Step -> BytecodeVM_PlayAudioBlocking
```

## See Also

- [PlayAudio](../audio/play-audio.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
