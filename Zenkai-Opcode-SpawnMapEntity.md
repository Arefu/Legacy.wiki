# SpawnMapEntity

General-purpose map entity spawn by type at a position — the map-scoped counterpart to the character/item-specific spawn opcodes.

## Syntax

```cpp
SpawnMapEntity(entityType, x, y)
```

## Parameters

**entityType**  
`Integer`  
Entity type id.

**x**  
`Integer`  
Spawn X.

**y**  
`Integer`  
Spawn Y.

## Remarks

General-purpose map entity spawn by type at a position — the map-scoped counterpart to the character/item-specific spawn opcodes.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(entityType)
0x00, N           // PushByte(x)
0x00, N           // PushByte(y)
0x02, 0x7F        // Step -> BytecodeVM_SpawnMapEntity
```

## See Also

- [TriggerMapEvent](Zenkai-Opcode-TriggerMapEvent)
- [SpawnCharacterEntity](Zenkai-Opcode-SpawnCharacterEntity)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
