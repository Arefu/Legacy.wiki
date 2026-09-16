# StopAudio

Stops a specific currently-playing sound effect by id.

## Syntax

```cpp
StopAudio(soundId)
```

## Parameters

**soundId**  
`Integer`  
Sound effect id.

## Remarks

Stops a specific currently-playing sound effect by id.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(soundId)
0x02, 0x2F        // Step -> BytecodeVM_StopAudio
```

## See Also

- [PlayAudio](Zenkai-Opcode-PlayAudio)
- [StopAllAudio](Zenkai-Opcode-StopAllAudio)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
