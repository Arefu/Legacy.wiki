# SetCharacterFlag_Bit5

Sets bit 5 (`0x20`) of `characters[charIdx].flags`.

## Syntax

```cpp
SetCharacterFlag_Bit5(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Sets bit 5 (`0x20`) of `characters[charIdx].flags`. Bit meaning not confirmed in-game.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x52        // Step -> BytecodeVM_SetCharacterFlag_Bit5
```

## See Also

- [SetCharacterFlag_Bit0](../character/set-character-flag-bit0.md)
- [SetCharacterFlag_Dynamic](../character/set-character-flag-dynamic.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
