# PickUpItem

Pops an item id and fires `g_ItemsInGame[itemId].OnItemPickUp` — this is the standard "give the player an item" action, and is exactly how the YAJIROBE Senzu Bean dialog event grants its gift (see `DBZKit/Dialog_Format.md` for the full trace).

## Syntax

```cpp
PickUpItem(itemId)
```

## Parameters

**itemId**  
`Integer`  
Item id to grant.

## Remarks

Pops an item id and fires `g_ItemsInGame[itemId].OnItemPickUp` — this is the standard "give the player an item" action, and is exactly how the YAJIROBE Senzu Bean dialog event grants its gift (see `DBZKit/Dialog_Format.md` for the full trace). No text box of its own — pair it with a text/dialog entry to announce the pickup.

## Examples

From the same YAJIROBE dialog conversation — a mode-0 (script-only, no text box) dialog entry that grants the item, then chains to a text entry announcing it:

**ROM Address:** `0x083B6010`

```cpp
0x00, 0x00        // PushByte(0)      -- item id 0 (Senzu Bean)
0x02, 0x1A        // Step -> PickUpItem
0x11              // END
```

## See Also

- [RemoveItem](Zenkai-Opcode-RemoveItem)
- [RemoveItems](Zenkai-Opcode-RemoveItems)
- [StackGetItemCount](Zenkai-Opcode-StackGetItemCount)
- [SpawnItem](Zenkai-Opcode-SpawnItem)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
