# NPCFireKiBlast

Makes an NPC fire a ki blast toward (x, y). Blocks the script until the blast reaches its destination or hits an object.

## Syntax

```cpp
NPCFireKiBlast(charIdx, x, y, speed)
```

## Parameters

**charIdx**  
`Integer`  
The NPC firing the blast. Must exist on the current map.

**x**  
`Integer`  
Destination X.

**y**  
`Integer`  
Destination Y.

**speed**  
`Integer`  
Projectile speed. Larger is faster.

## Remarks

Blocks until the blast lands.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(x)
0x00, N           // PushByte(y)
0x00, N           // PushByte(speed)
0x02, 0x63        // Step -> NPCFireKiBlast
```

## See Also

- [NPCFireKiBlastAtEntity](Zenkai-Opcode-NPCFireKiBlastAtEntity)
- [NPCFireBigBangAtEntity](Zenkai-Opcode-NPCFireBigBangAtEntity)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
