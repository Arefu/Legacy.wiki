# LoadMapNoEntities

Like `LoadMapWithEntities`, but skips spawning the map's entity list (NPCs, items, etc.) — just terrain and the player.

## Syntax

```cpp
LoadMapNoEntities(world, area, variant, spawnX, spawnY)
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

Like `LoadMapWithEntities`, but skips spawning the map's entity list (NPCs, items, etc.) — just terrain and the player.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(world)
0x00, N           // PushByte(area)
0x00, N           // PushByte(variant)
0x00, N           // PushByte(spawnX)
0x00, N           // PushByte(spawnY)
0x02, 0x24        // Step -> BytecodeVM_LoadMapNoEntities
```

## See Also

- [LoadMapWithEntities](Zenkai-Opcode-LoadMapWithEntities)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
