# AddEXP

Adds experience points to the active party character, potentially triggering a level-up.

## Syntax

```cpp
AddEXP(amount)
```

## Parameters

**amount**  
`Integer`  
EXP amount to add.

## Remarks

The EXP goes to the active party character (the one set by `SetActiveCharacter`). There is no character argument. The game's boss scripts call [FindPlayerEntity](Zenkai-Opcode-FindPlayerEntity) just before it, but that has no effect on who gets the EXP. Contrast with `SetCharacterLevel`'s direct level assignment.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(amount)
0x02, 0x8B        // Step -> BytecodeVM_AddEXP
```

## See Also

- [SetCharacterLevel](Zenkai-Opcode-SetCharacterLevel)
- [StackGetCharLevel](Zenkai-Opcode-StackGetCharLevel)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
