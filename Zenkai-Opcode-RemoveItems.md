# RemoveItems

Removes a specific quantity of an item from inventory in one call.

## Syntax

```cpp
RemoveItems(itemId, count)
```

## Parameters

**itemId**  
`Integer`  
Item id.

**count**  
`Integer`  
Number to remove.

## Remarks

Removes a specific quantity of an item from inventory in one call.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(itemId)
0x00, N           // PushByte(count)
0x02, 0x4D        // Step -> BytecodeVM_RemoveItems
```

## See Also

- [RemoveItem](Zenkai-Opcode-RemoveItem)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
