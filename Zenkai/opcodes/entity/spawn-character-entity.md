# SpawnCharacterEntity

Pops 3 values and calls `MapScript_CreateCharacter`, adding the result to the live entity list — spawns a party/NPC character entity onto the current map.

## Syntax

```cpp
SpawnCharacterEntity(variant, index, charId)
```

## Parameters

**variant**  
`Integer`  
Popped first.

**index**  
`Integer`  
Popped second.

**charId**  
`Integer`  
Popped third — the character to spawn.

## Remarks

Pops 3 values and calls `MapScript_CreateCharacter`, adding the result to the live entity list — spawns a party/NPC character entity onto the current map.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(variant)
0x00, N           // PushByte(index)
0x00, N           // PushByte(charId)
0x02, 0x33        // Step -> BytecodeVM_SpawnCharacterEntity
```

## See Also

- [DespawnEntity](../entity/despawn-entity.md)
- [FindCharacterEntity](../entity/find-character-entity.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
