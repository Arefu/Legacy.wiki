# StackGetCharEP

Pops a character index and pushes their current EP.

## Syntax

```cpp
StackGetCharEP(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Pushes that character's current EP onto the VM stack.

Pops a character index and pushes their current EP.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x6A        // Step -> BytecodeVM_StackGetCharEP
```

## See Also

- [SetCharEP](../character/set-char-ep.md)
- [PushActiveCharEP](../character/push-active-char-ep.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
