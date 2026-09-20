# DrawSprite

Draws a character sprite at a position on the map.

## Syntax

```cpp
DrawSprite(spriteId, x, y)
```

## Parameters

**spriteId**  
`Integer`  
The sprite to draw (for example 54 is Gohan). It does not have to be on the map already.

**x**  
`Integer`  
X position, in world pixels.

**y**  
`Integer`  
Y position, in world pixels.

## Remarks

It is a plain sprite: it has no behaviour of its own and is separate from any entity already on the map. Tested in-game: `DrawSprite(54, 193, 602)` draws Gohan at that position.

The game uses it in Zone 8 Area 50, where three triggers spawn sprite 43 at (200, 8) as part of an ordered puzzle that tracks story flags 114, 115 and 116:

```cpp
PlayAudio(49);
SetStoryFlag(114);
DrawSprite(43, 200, 8);
```

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(spriteId)
0x00, N           // PushByte(x)
0x00, N           // PushByte(y)
0x02, 0x7C        // Step -> DrawSprite
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
