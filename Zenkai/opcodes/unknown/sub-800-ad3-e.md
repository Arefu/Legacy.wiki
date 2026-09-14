# sub_800AD3E

**LOW CONFIDENCE.** Pops 2 (each offset by +15 — likely converting a tile coordinate to a pixel coordinate, or centering within a tile), spawns an entity via `sub_8016AB4`, adds to the entity list.

## Syntax

```cpp
sub_800AD3E(y, x)
```

## Parameters

**y**  
`Integer`  
Popped first, offset by +15.

**x**  
`Integer`  
Popped second, offset by +15.

## Remarks

**LOW CONFIDENCE.** Pops 2 (each offset by +15 — likely converting a tile coordinate to a pixel coordinate, or centering within a tile), spawns an entity via `sub_8016AB4`, adds to the entity list. Purpose unknown beyond "spawn something at a tile position".

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(y)
0x00, N           // PushByte(x)
0x02, 0x78        // Step -> sub_800AD3E
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
