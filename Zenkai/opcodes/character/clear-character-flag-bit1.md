# ClearCharacterFlag_Bit1

Clears bit 1 of `characters[charIdx].flags`.

## Syntax

```cpp
ClearCharacterFlag_Bit1(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Clears bit 1 of `characters[charIdx].flags`. Inverse of `SetCharacterFlag_Bit1`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x51        // Step -> BytecodeVM_ClearCharacterFlag_Bit1
```

## See Also

- [SetCharacterFlag_Bit1](../character/set-character-flag-bit1.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
