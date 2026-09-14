# ClearCharacterFlag_Bit0

Clears bit 0 of `characters[charIdx].flags`.

## Syntax

```cpp
ClearCharacterFlag_Bit0(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Clears bit 0 of `characters[charIdx].flags`. Inverse of `SetCharacterFlag_Bit0`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x5B        // Step -> BytecodeVM_ClearCharacterFlag_Bit0
```

## See Also

- [SetCharacterFlag_Bit0](../character/set-character-flag-bit0.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
