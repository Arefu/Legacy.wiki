# SetCharacterFlag_Bit1

Sets bit 1 of `characters[charIdx].flags`.

## Syntax

```cpp
SetCharacterFlag_Bit1(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Sets bit 1 of `characters[charIdx].flags`. Pairs with `ClearCharacterFlag_Bit1`. Bit meaning not confirmed in-game.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x50        // Step -> BytecodeVM_SetCharacterFlag_Bit1
```

## See Also

- [ClearCharacterFlag_Bit1](../character/clear-character-flag-bit1.md)
- [SetCharacterFlag_Bit0](../character/set-character-flag-bit0.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
