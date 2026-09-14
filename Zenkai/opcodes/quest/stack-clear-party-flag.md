# StackClearPartyFlag

Pops a value and calls `BytecodeVM_ClearFlag(&g_PartyState, val)` — clears a party-scoped flag.

## Syntax

```cpp
StackClearPartyFlag(flagId)
```

## Parameters

**flagId**  
`Integer`  
Flag id, popped from the stack.

## Remarks

Pops a value and calls `BytecodeVM_ClearFlag(&g_PartyState, val)` — clears a party-scoped flag. Sibling of `StackSetPartyFlag`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(flagId)
0x02, 0x1C        // Step -> BytecodeVM_StackClearPartyFlag
```

## See Also

- [StackSetPartyFlag](../quest/stack-set-party-flag.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
