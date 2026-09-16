# SetCharacterFlag_Dynamic

Generic bit-set for bits 2 and above, where the bit position is itself a script argument instead of hardcoded — use this instead of adding more fixed-bit opcodes for new flags.

## Syntax

```cpp
SetCharacterFlag_Dynamic(charIdx, bitIndex)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

**bitIndex**  
`Integer`  
Bit position (0-based, applied as `flags \|= 4 << bitIndex`, i.e. starts at bit 2).

## Remarks

Generic bit-set for bits 2 and above, where the bit position is itself a script argument instead of hardcoded — use this instead of adding more fixed-bit opcodes for new flags.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(bitIndex)
0x02, 0x53        // Step -> BytecodeVM_SetCharacterFlag_Dynamic
```

## See Also

- [SetCharacterInPartyFlag](Zenkai-Opcode-SetCharacterInPartyFlag)
- [SetCharacterFlag_Bit1](Zenkai-Opcode-SetCharacterFlag_Bit1)
- [SetCharacterFlag_Bit5](Zenkai-Opcode-SetCharacterFlag_Bit5)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
