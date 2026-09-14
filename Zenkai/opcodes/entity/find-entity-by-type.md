# FindEntityByType

Finds the first map entity of a given type.

## Syntax

```cpp
FindEntityByType(type)
```

## Parameters

**type**  
`Integer`  
Entity type id.

## Remarks

Pushes a handle to the first matching entity onto the VM stack.

Finds the first map entity of a given type.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(type)
0x02, 0x1E        // Step -> BytecodeVM_FindEntityByType
```

## See Also

- [FindCharacterEntity](../entity/find-character-entity.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
