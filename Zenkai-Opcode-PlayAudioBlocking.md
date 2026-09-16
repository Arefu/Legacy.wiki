# PlayAudioBlocking

Queues a sound effect and blocks script execution until the associated command completes.

> [!NOTE]
> This opcode pops two values from the stack, not one.

## Syntax

```cpp
PlayAudioBlocking(soundId, param2)
```

## Parameters

**soundId**  
`Integer`  
Not passed to the audio queue call. Purpose not confirmed.

**param2**  
`Integer`  
Purpose not confirmed.

## Remarks

Queues a sound effect and blocks script execution until the associated command completes.

> [!NOTE]
> This opcode pops two values from the stack, not one. Neither value is passed to the underlying audio-queue call, which uses fixed sound data, volume, and pan. Both values are instead forwarded to a generic entity-command builder dispatched alongside the audio. Their exact purpose is unresolved.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(soundId)
0x00, N           // PushByte(param2)
0x02, 0x41        // Step -> BytecodeVM_PlayAudioBlocking
```

## See Also

- [PlayAudio](Zenkai-Opcode-PlayAudio)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
