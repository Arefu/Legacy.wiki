# PlaySFX

Plays sound effect `sfxId`, queued on a character's command queue.

## Syntax

```cpp
PlaySFX(charIdx, sfxId)
```

## Parameters

**charIdx**  
`Integer`  
Must exist on the current map. Selects the entity command queue the sound is queued on; the sound itself does not use the entity.

**sfxId**  
`Integer`  
Index into the game's sound-effect table.

## Remarks

The sound plays when the character's command queue reaches it, so inside a `BeginCommandBatch` / `CommitCommandBatch` block it lines up with that entity's other queued commands (velocity changes, screen shakes, animations). Use `PlayAudio` for an immediate sound with no entity.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(sfxId)
0x02, 0x70        // Step -> PlaySFX
```

## See Also

- [PlayAudio](Zenkai-Opcode-PlayAudio)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
