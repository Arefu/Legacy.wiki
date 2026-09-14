# DespawnCharacterAndRecordPosition

Despawns a character's entity and records its last position/facing into `g_MapState` — so re-entering the map can restore it there.

## Syntax

```cpp
DespawnCharacterAndRecordPosition(charIdx, mapEventId)
```

## Parameters

**charIdx**  
`Integer`  
Character to despawn.

**mapEventId**  
`Integer`  
Recorded alongside the position — likely which map-state slot to update.

## Remarks

Despawns a character's entity and records its last position/facing into `g_MapState` — so re-entering the map can restore it there. If the despawned entity was the current player character, also sets `g_PlayerWasDespawned`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(mapEventId)
0x02, 0x68        // Step -> BytecodeVM_DespawnCharacterAndRecordPosition
```

## See Also

- [DespawnEntity](../entity/despawn-entity.md)
- [SetPlayerVisible](../entity/set-player-visible.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
