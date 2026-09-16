# ClearCharacterInPartyFlag

Clears bit 0 of `characters[charIdx].flags`.

## Syntax

```cpp
ClearCharacterInPartyFlag(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Clears bit 0 of `characters[charIdx].flags`. Removes a character from the active party — inverse of `SetCharacterInPartyFlag`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x5B        // Step -> BytecodeVM_ClearCharacterInPartyFlag
```

## See Also

- [SetCharacterInPartyFlag](Zenkai-Opcode-SetCharacterInPartyFlag)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
