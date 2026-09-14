# StackGetCharMaxEP

Pops a character index and pushes their max EP.

## Syntax

```cpp
StackGetCharMaxEP(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Pushes that character's max EP onto the VM stack.

Pops a character index and pushes their max EP.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x6C        // Step -> BytecodeVM_StackGetCharMaxEP
```

## See Also

- [StackGetCharEP](../character/stack-get-char-ep.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
