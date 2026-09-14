# StackGetCharMaxHP

Pops a character index and pushes their max HP.

## Syntax

```cpp
StackGetCharMaxHP(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Pushes that character's max HP onto the VM stack.

Pops a character index and pushes their max HP.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x6B        // Step -> BytecodeVM_StackGetCharMaxHP
```

## See Also

- [StackGetCharHP](../character/stack-get-char-hp.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
