# SetCollisionRect

Sets a collision rectangle (blocking region) on the current map.

## Syntax

```cpp
SetCollisionRect(x, y, w, h)
```

## Parameters

**x**  
`Integer`  
Rect X.

**y**  
`Integer`  
Rect Y.

**w**  
`Integer`  
Rect width.

**h**  
`Integer`  
Rect height.

## Remarks

Sets a collision rectangle (blocking region) on the current map. Exact argument count/order not exhaustively verified against disassembly this session — treat as best-effort based on naming and typical usage.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(x)
0x00, N           // PushByte(y)
0x00, N           // PushByte(w)
0x00, N           // PushByte(h)
0x02, 0x47        // Step -> BytecodeVM_SetCollisionRect
```

## See Also

- [ClearCollisionRect](../entity/clear-collision-rect.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
