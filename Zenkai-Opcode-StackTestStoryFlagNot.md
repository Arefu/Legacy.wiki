# StackTestStoryFlagNot

Pops a flag id and pushes whether that global story flag is **not** set — the negated sibling of `StackTestStoryFlag`, saving a separate `StackNot` (`0x05`) instruction in common scripts.

**RENAMED 2026-09-19** (was `StackTestQuestFlagNot`) — see [StackTestStoryFlag](Zenkai-Opcode-StackTestStoryFlag) for why.

## Syntax

```cpp
StackTestStoryFlagNot(flagId)
```

## Parameters

**flagId**  
`Integer`  
Story flag id.

## Remarks

Pushes a boolean (inverted) onto the VM stack.

Pops a flag id and pushes whether that global story flag is **not** set — the negated sibling of `StackTestStoryFlag`, saving a separate `StackNot` (`0x05`) instruction in common scripts.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(flagId)
0x02, 0x14        // Step -> BytecodeVM_StackTestStoryFlagNot
```

## See Also

- [StackTestStoryFlag](Zenkai-Opcode-StackTestStoryFlag)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
