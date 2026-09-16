# MoveEntityToPosition

Moves an entity toward a specific position.

## Syntax

```cpp
MoveEntityToPosition(charIdx, x, y)
```

## Parameters

**charIdx**  
`Integer`  
Entity to move.

**x**  
`Integer`  
Target X.

**y**  
`Integer`  
Target Y.

## Remarks

Moves an entity toward a specific position.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(x)
0x00, N           // PushByte(y)
0x02, 0x36        // Step -> BytecodeVM_MoveEntityToPosition
```

## See Also

- [SetEntityPosition](Zenkai-Opcode-SetEntityPosition)
- [SetEntityFacing](Zenkai-Opcode-SetEntityFacing)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
