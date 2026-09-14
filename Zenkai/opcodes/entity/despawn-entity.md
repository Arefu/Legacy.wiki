# DespawnEntity

Removes an entity from the map's live entity list.

## Syntax

```cpp
DespawnEntity(entityHandle)
```

## Parameters

**entityHandle**  
`Integer`  
Entity handle.

## Remarks

Removes an entity from the map's live entity list.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(entityHandle)
0x02, 0x34        // Step -> BytecodeVM_DespawnEntity
```

## See Also

- [SpawnCharacterEntity](../entity/spawn-character-entity.md)
- [DespawnCharacterAndRecordPosition](../entity/despawn-character-and-record-position.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
