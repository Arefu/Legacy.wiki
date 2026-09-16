# StackTestPartyMemberFlag

Pops two values and calls `PartyState_TestQuestFlag(&g_PartyState, a, b)`, pushing the result.

## Syntax

```cpp
StackTestPartyMemberFlag(a, b)
```

## Parameters

**a**  
`Integer`  
Not fully confirmed which of (a, b) is the member index vs. the flag id — see Remarks.

**b**  
`Integer`  
See above.

## Remarks

Pushes a boolean onto the VM stack.

Pops two values and calls `PartyState_TestQuestFlag(&g_PartyState, a, b)`, pushing the result. Distinct from `StackTestQuestFlag` (a *global* flag test) — this tests a flag scoped to a specific party member. Argument order (member vs. flag) is not yet confirmed; check both orderings against a known in-game flag if you need this precisely.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(a)
0x00, N           // PushByte(b)
0x02, 0x17        // Step -> BytecodeVM_StackTestPartyMemberFlag
```

## See Also

- [StackSetPartyFlag](Zenkai-Opcode-StackSetPartyFlag)
- [StackClearPartyFlag](Zenkai-Opcode-StackClearPartyFlag)
- [StackTestQuestFlag](Zenkai-Opcode-StackTestQuestFlag)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
