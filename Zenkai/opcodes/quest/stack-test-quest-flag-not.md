# StackTestQuestFlagNot

Pops a flag id and pushes whether that global quest flag is **not** set — the negated sibling of `StackTestQuestFlag`, saving a separate `StackNot` (`0x05`) instruction in common scripts.

## Syntax

```cpp
StackTestQuestFlagNot(flagId)
```

## Parameters

**flagId**  
`Integer`  
Quest flag id.

## Remarks

Pushes a boolean (inverted) onto the VM stack.

Pops a flag id and pushes whether that global quest flag is **not** set — the negated sibling of `StackTestQuestFlag`, saving a separate `StackNot` (`0x05`) instruction in common scripts.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(flagId)
0x02, 0x14        // Step -> BytecodeVM_StackTestQuestFlagNot
```

## See Also

- [StackTestQuestFlag](../quest/stack-test-quest-flag.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
