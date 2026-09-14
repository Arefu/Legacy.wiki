# SpawnItem

Spawns a pickup-able item entity on the map at a position, as opposed to `PickUpItem` which grants an item directly to inventory.

## Syntax

```cpp
SpawnItem(itemId, x, y)
```

## Parameters

**itemId**  
`Integer`  
Item id.

**x**  
`Integer`  
Spawn X.

**y**  
`Integer`  
Spawn Y.

## Remarks

Spawns a pickup-able item entity on the map at a position, as opposed to `PickUpItem` which grants an item directly to inventory. **Note:** opcode 92 is a duplicate table entry pointing at the exact same handler as this opcode — use either index, they are identical.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(itemId)
0x00, N           // PushByte(x)
0x00, N           // PushByte(y)
0x02, 0x57        // Step -> BytecodeVM_SpawnItem
```

## See Also

- [PickUpItem](../quest/pick-up-item.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
