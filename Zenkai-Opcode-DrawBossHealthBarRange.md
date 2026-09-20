# DrawBossHealthBarRange

Draws a boss health bar like [DrawBossHealthBar](Zenkai-Opcode-DrawBossHealthBar), but the enemy only drains part of the bar. Use it to stage a fight.

## Syntax

```cpp
DrawBossHealthBarRange(charIdx, minPercent, maxPercent)
```

## Parameters

**charIdx**  
`Integer`  
The sprite id of the boss (an enemy's `spriteId`; 0 is the player) whose health the bar shows. It must be on the map. An id with no matching entity gives an empty bar.

**minPercent**  
`Integer`  
How full the bar is (0 to 100) when the enemy's health reaches 0. With 0 the bar empties completely; with 25 it stops a quarter full.

**maxPercent**  
`Integer`  
How full the bar is (0 to 100) when the enemy is at full health. With 100 the bar starts completely full; with 50 it starts half full.

## Remarks

The bar is full-length at 100 and empty at 0. The enemy's health moves it between `minPercent` (at 0 health) and `maxPercent` (at full health), so `DrawBossHealthBarRange(boss, 0, 100)` is the same as `DrawBossHealthBar(boss)`.

To stage a fight, give each stage its own section of the bar:

```cpp
DrawBossHealthBarRange(7, 50, 100);   // stage 1: starts full, drains to half
// ... the first enemy is defeated, the next stage begins ...
DrawBossHealthBarRange(8, 0, 50);     // stage 2: starts half full, drains to empty
```

Tested in-game: with `(10, 100)` the bar stopped at 10% when the enemy died. The game uses ranges such as `(25, 100)`, `(25, 50)` and `(50, 75)`.

The bar is 60 steps long. Its fill is `minPercent` plus the range up to `maxPercent` scaled by the entity's current health over its maximum. The current health is read from the entity and the maximum from its stat entry, which is what a map-placed enemy (`CombatEntity`) provides.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(minPercent)
0x00, N           // PushByte(maxPercent)
0x02, 0x5A        // Step -> DrawBossHealthBarRange
```

## See Also

- [DrawBossHealthBar](Zenkai-Opcode-DrawBossHealthBar)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
