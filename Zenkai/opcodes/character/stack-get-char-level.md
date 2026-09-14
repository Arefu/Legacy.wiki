# StackGetCharLevel

Pops a character index and pushes their current level.

## Syntax

```cpp
StackGetCharLevel(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Pushes that character's level onto the VM stack.

Pops a character index and pushes their current level.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x16        // Step -> BytecodeVM_StackGetCharLevel
```

## See Also

- [SetCharacterLevel](../character/set-character-level.md)
- [AddEXP](../character/add-exp.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
