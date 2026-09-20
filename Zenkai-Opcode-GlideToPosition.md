# GlideToPosition

Moves an entity to a position at a given speed without playing a walking animation.

## Syntax

```cpp
GlideToPosition(charIdx, x, y, speed)
```

## Parameters

**charIdx**  
`Integer`  
Must exist on the current map. The entity to move.

**x**  
`Integer`  
Destination X, in world pixels.

**y**  
`Integer`  
Destination Y, in world pixels.

**speed**  
`Integer`  
How fast it moves. The game uses 1000. Larger is faster.

## Remarks

Tested in-game: the entity glides to the spot and keeps whatever animation it already has, unlike [WalkToPosition](Zenkai-Opcode-WalkToPosition), which plays a walk cycle. [FlyToPosition](Zenkai-Opcode-FlyToPosition) is the other direct-move opcode.

The game uses it once, in Zone 14 Area 2, when Cell (sprite 30) knocks Hercule (sprite 72) back at the Cell Games. After his hurt animation Hercule glides off to (448, 850) and is despawned:

```cpp
BeginCommandBatch();
SetEntityAnimation(30, 6);          // Cell attacks
EntityWaitTouchPlayer(72);          // ... until the hit reaches Hercule
PlayDamageEffect(72);
SetEntityAnimation(72, 29);         // Hercule's hurt animation
GlideToPosition(72, 448, 850, 1000);   // knocked away
CommitCommandBatch();
```

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(x)
0x00, N           // PushByte(y)
0x00, N           // PushByte(speed)
0x02, 0x88        // Step -> GlideToPosition
```

## See Also

- [WalkToPosition](Zenkai-Opcode-WalkToPosition)
- [FlyToPosition](Zenkai-Opcode-FlyToPosition)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
