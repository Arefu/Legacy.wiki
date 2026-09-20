# SetEntityAnimation

Sets an entity's current animation.

## Syntax

```cpp
SetEntityAnimation(charIdx, animId)
```

## Parameters

**charIdx**  
`Integer`  
Entity to animate.

**animId**  
`Integer`  
Animation id.

## Remarks

Sets an entity's current animation and holds that entity's command queue until the animation has finished. [SetEntityAnimationNoWait](Zenkai-Opcode-SetEntityAnimationNoWait) starts it without waiting.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(animId)
0x02, 0x39        // Step -> BytecodeVM_SetEntityAnimation
```

## See Also

- [EntityWaitTouchPlayer](Zenkai-Opcode-EntityWaitTouchPlayer)
- [SetEntityAnimationNoWait](Zenkai-Opcode-SetEntityAnimationNoWait)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
