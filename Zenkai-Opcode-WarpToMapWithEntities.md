# WarpToMapWithEntities

Warps to a map (with a transition, as opposed to `LoadMapWithEntities`'s initial/cold load) and spawns its entities.

## Syntax

```cpp
WarpToMapWithEntities(world, area, variant, spawnX, spawnY)
```

## Parameters

**world**  
`Integer`  
World id.

**area**  
`Integer`  
Area id.

**variant**  
`Integer`  
Map variant id.

**spawnX**  
`Integer`  
Player spawn X.

**spawnY**  
`Integer`  
Player spawn Y.

## Remarks

Warps to a map (with a transition, as opposed to `LoadMapWithEntities`'s initial/cold load) and spawns its entities. Same argument shape as `LoadMapWithEntities`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(world)
0x00, N           // PushByte(area)
0x00, N           // PushByte(variant)
0x00, N           // PushByte(spawnX)
0x00, N           // PushByte(spawnY)
0x02, 0x26        // Step -> BytecodeVM_WarpToMapWithEntities
```

## See Also

- [WarpToMapNoEntities](Zenkai-Opcode-WarpToMapNoEntities)
- [LoadMapWithEntities](Zenkai-Opcode-LoadMapWithEntities)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
