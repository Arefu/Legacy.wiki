# PlayAudio

Plays a one-shot sound effect by id, without blocking script execution.

## Syntax

```cpp
PlayAudio(soundId)
```

## Parameters

**soundId**  
`Integer`  
Sound effect id.

## Remarks

Plays a one-shot sound effect by id, without blocking script execution.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(soundId)
0x02, 0x2E        // Step -> BytecodeVM_PlayAudio
```

## See Also

- [StopAudio](../audio/stop-audio.md)
- [PlayAudioBlocking](../audio/play-audio-blocking.md)
- [PlayAudioVolume](../audio/play-audio-volume.md)
- [PlayMusic](../../Audio/PlayMusic.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
