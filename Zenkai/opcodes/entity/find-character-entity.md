# FindCharacterEntity

Looks up the live map entity for a given character index.

## Syntax

```cpp
FindCharacterEntity(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Pushes a handle to that character's map entity (or null if not spawned) onto the VM stack.

Looks up the live map entity for a given character index. Use before issuing entity-command opcodes if you need to check an entity exists first.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x1D        // Step -> BytecodeVM_FindCharacterEntity
```

## See Also

- [FindEntityByType](../entity/find-entity-by-type.md)
- [SpawnCharacterEntity](../entity/spawn-character-entity.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
