# SetEntityPosition

Directly sets an entity's position (a teleport, not a move-toward — see `MoveEntityToPosition` for the animated version).

## Syntax

```cpp
SetEntityPosition(charIdx, x, y)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

**x**  
`Integer`  
New X.

**y**  
`Integer`  
New Y.

## Remarks

Directly sets an entity's position (a teleport, not a move-toward — see `MoveEntityToPosition` for the animated version).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(x)
0x00, N           // PushByte(y)
0x02, 0x90        // Step -> BytecodeVM_SetEntityPosition
```

## See Also

- [PushEntityPosition](../entity/push-entity-position.md)
- [MoveEntityToPosition](../entity/move-entity-to-position.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
