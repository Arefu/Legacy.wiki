# SetMapRestoreFlag

Marks whether the current map state should be restored (vs.

## Syntax

```cpp
SetMapRestoreFlag(flag)
```

## Parameters

**flag**  
`Integer`  
Boolean-ish value.

## Remarks

Marks whether the current map state should be restored (vs. reset) on re-entry — pairs with `RestoreMap`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(flag)
0x02, 0x22        // Step -> BytecodeVM_SetMapRestoreFlag
```

## See Also

- [RestoreMap](Zenkai-Opcode-RestoreMap)
- [ReloadMap](Zenkai-Opcode-ReloadMap)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
