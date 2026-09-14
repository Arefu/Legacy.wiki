# StackTestQuestFlag

Pops a flag id and pushes whether that global quest flag is set.

## Syntax

```cpp
StackTestQuestFlag(flagId)
```

## Parameters

**flagId**  
`Integer`  
Quest flag id.

## Remarks

Pushes a boolean onto the VM stack.

Pops a flag id and pushes whether that global quest flag is set.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(flagId)
0x02, 0x13        // Step -> BytecodeVM_StackTestQuestFlag
```

## See Also

- [StackTestQuestFlagNot](../quest/stack-test-quest-flag-not.md)
- [SetQuestFlag](../quest/set-quest-flag.md)
- [StackTestPartyMemberFlag](../quest/stack-test-party-member-flag.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
