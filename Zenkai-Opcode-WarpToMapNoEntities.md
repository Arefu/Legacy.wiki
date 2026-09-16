# WarpToMapNoEntities

Warps to a map without spawning its entity list.

## Syntax

```cpp
WarpToMapNoEntities(world, area, variant, spawnX, spawnY)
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

Warps to a map without spawning its entity list. Real ROM usage: the level-up transition script warps to zone 1 area 1 at (200, 664) — see the worked example below.

## Examples

From [Intro Sequence Script #2](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts#intro-sequence-script-2):

**ROM Address:** `0x083B831B`

```cpp
0x1D, 5, 2, 2, 2, 0x83, 0x10, 0x8A, 0x30, 2   // PushMultiVarint(5) -> [1, 1, 1, 200, 664]
0x02, 0x27        // Step -> WarpToMapNoEntities
```

## See Also

- [WarpToMapWithEntities](Zenkai-Opcode-WarpToMapWithEntities)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
