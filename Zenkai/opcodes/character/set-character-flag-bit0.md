# SetCharacterFlag_Bit0

Sets bit 0 of `characters[charIdx].flags`.

## Syntax

```cpp
SetCharacterFlag_Bit0(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Sets bit 0 of `characters[charIdx].flags`. Bit meaning not confirmed in-game — candidate "recruited/present in party" flag. Part of a bit-flag family; see also the other `*CharacterFlag*` opcodes and `ClearCharacterFlag_Bit0` (the inverse).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x4F        // Step -> BytecodeVM_SetCharacterFlag_Bit0
```

## See Also

- [ClearCharacterFlag_Bit0](../character/clear-character-flag-bit0.md)
- [SetCharacterFlag_Bit1](../character/set-character-flag-bit1.md)
- [SetCharacterFlag_Bit5](../character/set-character-flag-bit5.md)
- [SetCharacterFlag_Dynamic](../character/set-character-flag-dynamic.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
