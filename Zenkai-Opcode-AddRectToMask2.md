# AddRectToMask2

Adds a rectangle to the map's second collision bitmap ("mask 2"), the one projectiles are checked against. The inverse of [RemoveRectFromMask2](Zenkai-Opcode-RemoveRectFromMask2).

## Syntax

```cpp
AddRectToMask2(x1, y1, x2, y2)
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

No script in the game calls this opcode, so it is left out of Zenkai's autocomplete. It still compiles.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(x1)
0x00, N           // PushByte(y1)
0x00, N           // PushByte(x2)
0x00, N           // PushByte(y2)
0x02, 0x76        // Step -> AddRectToMask2
```

## See Also

- [RemoveRectFromMask2](Zenkai-Opcode-RemoveRectFromMask2)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
