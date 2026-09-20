# NPCFireBigBangAtEntity

Makes an NPC fire a Big Bang attack (a large ki blast, as Vegeta uses) at another character. It is the same as [NPCFireKiBlastAtEntity](Zenkai-Opcode-NPCFireKiBlastAtEntity) but with the bigger projectile, and it also does not block the script.

## Syntax

```cpp
NPCFireBigBangAtEntity(charIdx, targetCharIdx, speed)
```

## Parameters

**charIdx**  
`Integer`  
The NPC firing the attack. Must exist on the current map.

**targetCharIdx**  
`Integer`  
The character the attack is aimed at. Must exist on the current map.

**speed**  
`Integer`  
Projectile speed. Larger is faster. Must not be 0, or nothing moves.

## Remarks

The script carries on straight away, so pair the call with `PlayDamageEffect` on the target. The game's finale scene does this:

```cpp
BeginCommandBatch();
NPCFireBigBangAtEntity(137, 30, 100);
PlayDamageEffect(30);
PlaySFX(137, 20);
CommitCommandBatch();
FadeToWhite(20);
```

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(targetCharIdx)
0x00, N           // PushByte(speed)
0x02, 0x8E        // Step -> NPCFireBigBangAtEntity
```

## See Also

- [NPCFireKiBlastAtEntity](Zenkai-Opcode-NPCFireKiBlastAtEntity)
- [NPCFireKiBlast](Zenkai-Opcode-NPCFireKiBlast)
- [PlayDamageEffect](Zenkai-Opcode-PlayDamageEffect)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
