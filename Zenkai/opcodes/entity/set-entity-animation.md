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

Sets an entity's current animation.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(animId)
0x02, 0x39        // Step -> BytecodeVM_SetEntityAnimation
```

## See Also

- [sub_800A09A](../unknown/sub-800-a09-a.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
