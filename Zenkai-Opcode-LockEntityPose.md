# LockEntityPose

Locks an entity in a pose. It holds and does not reset, and the scene stays locked until something changes it.

## Syntax

```cpp
LockEntityPose(charIdx, value)
```

## Parameters

**charIdx**  
`Integer`  
Must exist on the current map. The entity to lock.

**value**  
`Integer`  
Selects the pose to lock. The game uses 41 right after animation 29; 27 and 42 also work (they raise the arm). Values that are not valid for the sprite show nothing.

## Remarks

Tested in-game. It is not a plain sprite frame number: values such as 0, 10, 20, 30 and 50 showed nothing on the player. What the value selects has not been fully worked out.

The game uses it once, in Zone 12 Area 4, when Cell absorbs an android. The one being absorbed is put in animation 29 and then locked:

```cpp
SetEntityAnimation(29, 27);     // Cell takes the absorbing pose
SetEntityAnimation(11, 29);
LockEntityPose(11, 41);
PlayAudio(0);
WaitFrames(60);
```

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(value)
0x02, 0x8C        // Step -> LockEntityPose
```

## See Also

- [SetEntityAnimation](Zenkai-Opcode-SetEntityAnimation)
- [SetEntityAnimationNoWait](Zenkai-Opcode-SetEntityAnimationNoWait)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
