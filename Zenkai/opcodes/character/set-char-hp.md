# SetCharHP

Directly sets a character's current HP.

## Syntax

```cpp
SetCharHP(charIdx, hp)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

**hp**  
`Integer`  
New HP value.

## Remarks

Directly sets a character's current HP.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(hp)
0x02, 0x6D        // Step -> BytecodeVM_SetCharHP
```

## See Also

- [StackGetCharHP](../character/stack-get-char-hp.md)
- [SetCharEP](../character/set-char-ep.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
