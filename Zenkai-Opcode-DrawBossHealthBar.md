# DrawBossHealthBar

Draws a boss health bar. It slides down into the top right of the screen and tracks the entity's current health.

## Syntax

```cpp
DrawBossHealthBar(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
The sprite id of the boss (an enemy's `spriteId`; 0 is the player) whose health the bar shows. It must be on the map. An id with no matching entity gives an empty bar.

## Remarks

Tested in-game: the bar drops in from the top right. The game calls it at the start of a boss fight, just before the boss music:

```cpp
SetPlayerVisible(1);
DrawBossHealthBar(48);
PlayMusic(35);
```

The bar reads the entity's current health and the maximum from its stat entry, which is what a map-placed enemy provides. The number is the enemy's sprite id (the `spriteId` on its map record, shown in Dragon Radar), not an entity index: the boss in Zone 2 Area 8 has `spriteId` 48. The bar has no health to read if no entity matches, or if the enemy's stat entry has 0 health, and then it stays empty. Hitting the enemy lowers its health and the bar follows. [DrawBossHealthBarRange](Zenkai-Opcode-DrawBossHealthBarRange) is the same bar with a partial range.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x55        // Step -> DrawBossHealthBar
```

## See Also

- [DrawBossHealthBarRange](Zenkai-Opcode-DrawBossHealthBarRange)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
