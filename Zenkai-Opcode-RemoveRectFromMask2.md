# RemoveRectFromMask2

Removes a rectangle from the map's second collision bitmap ("mask 2"), the one projectiles are checked against.

## Syntax

```cpp
RemoveRectFromMask2(x1, y1, x2, y2)
```

## Parameters

**x1**  
`Integer`  
Left edge of the rectangle, in world pixels.

**y1**  
`Integer`  
Top edge, in world pixels.

**x2**  
`Integer`  
Right edge, in world pixels.

**y2**  
`Integer`  
Bottom edge, in world pixels.

## Remarks

The ki blast update routines test a projectile against this bitmap and destroy it when it hits, so it is a second, projectile-only collision layer. The game calls this together with `SetCollisionRect` on the same rectangle when a scripted barrier opens (Zone 4 Area 70). [AddRectToMask2](Zenkai-Opcode-AddRectToMask2) is the inverse. Which state actually stops a blast has not been tested in-game.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(x1)
0x00, N           // PushByte(y1)
0x00, N           // PushByte(x2)
0x00, N           // PushByte(y2)
0x02, 0x75        // Step -> RemoveRectFromMask2
```

## See Also

- [AddRectToMask2](Zenkai-Opcode-AddRectToMask2)
- [SetCollisionRect](Zenkai-Opcode-SetCollisionRect)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
