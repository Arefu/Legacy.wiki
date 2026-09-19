# FlyToPosition

Flies an entity directly to a specific position (not ground pathing) — distinct from [WalkToPosition](Zenkai-Opcode-WalkToPosition).

## Syntax

```cpp
FlyToPosition(charIdx, x, y)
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

**CONFIRMED 2026-09.** Flies the entity directly to the target position, as opposed to opcode 53 (`WalkToPosition`), which uses ground pathing. Renamed from `MoveEntityToPosition`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(x)
0x00, N           // PushByte(y)
0x02, 0x36        // Step -> BytecodeVM_FlyToPosition
```

## See Also

- [WalkToPosition](Zenkai-Opcode-WalkToPosition)
- [SetEntityPosition](Zenkai-Opcode-SetEntityPosition)
- [SetEntityFacing](Zenkai-Opcode-SetEntityFacing)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
