# StackGetCharHP

Pops a character index and pushes their current HP (as opposed to `PushActiveCharHP`, which always reads the implicitly-active character).

## Syntax

```cpp
StackGetCharHP(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Pushes that character's current HP onto the VM stack.

Pops a character index and pushes their current HP (as opposed to `PushActiveCharHP`, which always reads the implicitly-active character).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x69        // Step -> BytecodeVM_StackGetCharHP
```

## See Also

- [SetCharHP](../character/set-char-hp.md)
- [PushActiveCharHP](../character/push-active-char-hp.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
