# PlayDamageEffect

Plays the "damage taken" effect on a character: a short colour flash. It is only the effect, not the hit animation.

## Syntax

```cpp
PlayDamageEffect(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Must exist on the current map. The character the effect is played on.

## Remarks

The effect lasts 12 frames, then clears itself. In the game's boss-hit sequences it sits alongside a sound, a screen shake and `SetEntityAnimation`, which is what actually plays the hit animation:

```cpp
ScreenShake(0, 20, 30);
PlaySFX(48, 31);
PlayDamageEffect(48);
SetEntityAnimation(48, 2);
```

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x5F        // Step -> PlayDamageEffect
```

## See Also

- [PlaySFX](Zenkai-Opcode-PlaySFX)
- [SetEntityAnimation](Zenkai-Opcode-SetEntityAnimation)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
