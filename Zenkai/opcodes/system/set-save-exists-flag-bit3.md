# SetSaveExistsFlag_Bit3

No arguments.

## Syntax

```cpp
SetSaveExistsFlag_Bit3()
```

## Remarks

No arguments. Sets bit 3 (`\|= 8`) of `g_PartyState.saveExists`. Sibling of `SetSaveExistsFlag_Bit2`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x72        // Step -> BytecodeVM_SetSaveExistsFlag_Bit3
```

## See Also

- [SetSaveExistsFlag_Bit2](../system/set-save-exists-flag-bit2.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
