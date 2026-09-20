# SpawnDustCloud

Spawns a small dust-cloud effect at (x, y).

## Syntax

```cpp
SpawnDustCloud(charIdx, x, y)
```

## Parameters

**charIdx**  
`Integer`  
Must exist on the current map.

**x**  
`Integer`  
X position of the dust cloud.

**y**  
`Integer`  
Y position of the dust cloud.

## Remarks

Only the dust cloud is spawned; there are no other explosion effects.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(x)
0x00, N           // PushByte(y)
0x02, 0x64        // Step -> SpawnDustCloud
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
