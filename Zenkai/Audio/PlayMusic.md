# PlayMusic

Starts playback of a background music track by ID. Any currently playing music is replaced.

## Syntax

```cpp
PlayMusic(trackId)
```

## Parameters

**trackId**  
`Integer`  
The ID of the music track to play.

## Remarks

Music playback begins immediately when this opcode is executed. If music is already playing it will
be replaced without fading out. To stop music without starting a new track use
[StopMusic](../opcodes/audio/stop-music.md). To fade out before switching tracks consider calling
[FadeOut](../opcodes/visual/fade-out.md) before this opcode.

## Examples

Play music track [23](https://github.com/Arefu/Legacy/wiki/Dragon-Bal-Z-%E2%80%90-Legacy-of-Goku-2-Music-Track-Names) during a world transition:

    PlayMusic(23)

From [Intro Sequence Script #1](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts#intro-sequence-script-1):

The index of this op code is 0x31 (49)
```cpp
0x00, 0x17        // PushByte(23)
0x02, 0x31        // Step → PlayMusic
```

## See Also

- [StopMusic](../opcodes/audio/stop-music.md)
- [PlayAudio](../opcodes/audio/play-audio.md)
- [StopAudio](../opcodes/audio/stop-audio.md)
- [FadeOut](../opcodes/visual/fade-out.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
