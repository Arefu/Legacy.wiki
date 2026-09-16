# RemoveItem

Pops an item id and removes one of that item from inventory.

## Syntax

```cpp
RemoveItem(itemId)
```

## Parameters

**itemId**  
`Integer`  
Item id.

## Remarks

Pops an item id and removes one of that item from inventory.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(itemId)
0x02, 0x4C        // Step -> BytecodeVM_RemoveItem
```

## See Also

- [RemoveItems](Zenkai-Opcode-RemoveItems)
- [PickUpItem](Zenkai-Opcode-PickUpItem)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
