# PlayAudioVolume

Plays a one-shot sound effect at an explicit volume, without blocking.

## Syntax

```cpp
PlayAudioVolume(soundId, volume)
```

## Parameters

**soundId**  
`Integer`  
Sound effect id.

**volume**  
`Integer`  
Playback volume.

## Remarks

Plays a one-shot sound effect at an explicit volume, without blocking.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(soundId)
0x00, N           // PushByte(volume)
0x02, 0x6F        // Step -> BytecodeVM_PlayAudioVolume
```

## See Also

- [PlayAudio](Zenkai-Opcode-PlayAudio)
- [PlayAudioBlocking](Zenkai-Opcode-PlayAudioBlocking)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
