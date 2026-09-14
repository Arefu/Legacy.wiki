# SetSaveExistsFlag_Bit2

No arguments.

## Syntax

```cpp
SetSaveExistsFlag_Bit2()
```

## Remarks

No arguments. Sets bit 2 (`\|= 4`) of `g_PartyState.saveExists`. Sibling of `SetSaveExistsFlag_Bit3`; together with whatever sets bits 0/1, this looks like a per-save-slot "this data category exists" bitfield used by the save/load screen.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x71        // Step -> BytecodeVM_SetSaveExistsFlag_Bit2
```

## See Also

- [SetSaveExistsFlag_Bit3](../system/set-save-exists-flag-bit3.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
