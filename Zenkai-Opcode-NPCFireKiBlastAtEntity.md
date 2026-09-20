# NPCFireKiBlastAtEntity

Makes an NPC fire a ki blast at another character. Unlike [NPCFireKiBlast](Zenkai-Opcode-NPCFireKiBlast), which aims at a position and blocks until the blast lands, this does not block the script.

## Syntax

```cpp
NPCFireKiBlastAtEntity(charIdx, targetCharIdx, speed)
```

## Parameters

**charIdx**  
`Integer`  
The NPC firing the blast. Must exist on the current map.

**targetCharIdx**  
`Integer`  
The character the blast is aimed at. Must exist on the current map.

**speed**  
`Integer`  
Projectile speed. Larger is faster.

## Remarks

The script carries on straight away, so pair the call with `EntityWaitTouchPlayer` on the target to wait for the hit, then play the reaction. The game's own tutorial fight (Zone 1 Area 2) does exactly this:

```cpp
NPCFireKiBlastAtEntity(11, 54, 120);
EntityWaitTouchPlayer(54);
PlaySFX(54, 34 + StackRand(3));
PlayDamageEffect(54);
SetEntityAnimation(54, 2);
```

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(targetCharIdx)
0x00, N           // PushByte(speed)
0x02, 0x60        // Step -> NPCFireKiBlastAtEntity
```

## See Also

- [NPCFireKiBlast](Zenkai-Opcode-NPCFireKiBlast)
- [PlayDamageEffect](Zenkai-Opcode-PlayDamageEffect)
- [PlaySFX](Zenkai-Opcode-PlaySFX)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
