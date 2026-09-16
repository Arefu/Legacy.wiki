# SetCharacterInPartyFlag

Sets bit 0 of `characters[charIdx].flags` — confirmed via `Character_GetActiveCount` (0x8003E00), which tests exactly this bit to count active party members.

## Syntax

```cpp
SetCharacterInPartyFlag(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Sets bit 0 of `characters[charIdx].flags` — confirmed via `Character_GetActiveCount` (0x8003E00), which tests exactly this bit to count active party members. Adds a character to the active party. Part of a bit-flag family; see also the other `*CharacterFlag*` opcodes and `ClearCharacterInPartyFlag` (the inverse).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x4F        // Step -> BytecodeVM_SetCharacterInPartyFlag
```

## See Also

- [ClearCharacterInPartyFlag](Zenkai-Opcode-ClearCharacterInPartyFlag)
- [SetCharacterFlag_Bit1](Zenkai-Opcode-SetCharacterFlag_Bit1)
- [SetCharacterFlag_Bit5](Zenkai-Opcode-SetCharacterFlag_Bit5)
- [SetCharacterFlag_Dynamic](Zenkai-Opcode-SetCharacterFlag_Dynamic)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
