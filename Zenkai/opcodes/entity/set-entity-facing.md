# SetEntityFacing

Sets an entity's facing direction.

## Syntax

```cpp
SetEntityFacing(charIdx, direction)
```

## Parameters

**charIdx**  
`Integer`  
Entity to update.

**direction**  
`Integer`  
Facing direction.

## Remarks

Sets an entity's facing direction.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(direction)
0x02, 0x37        // Step -> BytecodeVM_SetEntityFacing
```

## See Also

- [MoveEntityToPosition](../entity/move-entity-to-position.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
