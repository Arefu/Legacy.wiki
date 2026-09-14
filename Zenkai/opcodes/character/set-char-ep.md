# SetCharEP

Directly sets a character's current EP.

## Syntax

```cpp
SetCharEP(charIdx, ep)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

**ep**  
`Integer`  
New EP value.

## Remarks

Directly sets a character's current EP.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(ep)
0x02, 0x6E        // Step -> BytecodeVM_SetCharEP
```

## See Also

- [StackGetCharEP](../character/stack-get-char-ep.md)
- [SetCharHP](../character/set-char-hp.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
