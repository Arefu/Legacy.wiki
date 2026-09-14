# AddEXP

Adds experience points to a character, potentially triggering a level-up.

## Syntax

```cpp
AddEXP(charIdx, amount)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

**amount**  
`Integer`  
EXP amount to add.

## Remarks

Adds experience points to a character, potentially triggering a level-up. Contrast with `SetCharacterLevel`'s direct level assignment.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(amount)
0x02, 0x8B        // Step -> BytecodeVM_AddEXP
```

## See Also

- [SetCharacterLevel](../character/set-character-level.md)
- [StackGetCharLevel](../character/stack-get-char-level.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
