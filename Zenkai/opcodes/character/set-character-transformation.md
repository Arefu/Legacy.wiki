# SetCharacterTransformation

Sets a character's transformation state (e.g.

## Syntax

```cpp
SetCharacterTransformation(charIdx, formId)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

**formId**  
`Integer`  
Transformation form id.

## Remarks

Sets a character's transformation state (e.g. base/Kaioken/Super Saiyan-equivalent forms in this game's power-up system).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(formId)
0x02, 0x49        // Step -> BytecodeVM_SetCharacterTransformation
```

## See Also

- [PushActiveCharIsTransformed](../character/push-active-char-is-transformed.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
