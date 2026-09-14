# StackSetPartyFlag

Pops a value and calls `BytecodeVM_SetFlag(&g_PartyState, val)` — sets a party-scoped flag (as opposed to `SetQuestFlag`'s global flag).

## Syntax

```cpp
StackSetPartyFlag(flagId)
```

## Parameters

**flagId**  
`Integer`  
Flag id, popped from the stack.

## Remarks

Pops a value and calls `BytecodeVM_SetFlag(&g_PartyState, val)` — sets a party-scoped flag (as opposed to `SetQuestFlag`'s global flag).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(flagId)
0x02, 0x1B        // Step -> BytecodeVM_StackSetPartyFlag
```

## See Also

- [StackClearPartyFlag](../quest/stack-clear-party-flag.md)
- [StackTestPartyMemberFlag](../quest/stack-test-party-member-flag.md)
- [SetQuestFlag](../quest/set-quest-flag.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
