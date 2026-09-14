# SetQuestFlag

Sets a global quest flag — the write counterpart to `StackTestQuestFlag`.

## Syntax

```cpp
SetQuestFlag(flagId)
```

## Parameters

**flagId**  
`Integer`  
Quest flag id.

## Remarks

Sets a global quest flag — the write counterpart to `StackTestQuestFlag`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(flagId)
0x02, 0x80        // Step -> BytecodeVM_SetQuestFlag
```

## See Also

- [StackTestQuestFlag](../quest/stack-test-quest-flag.md)
- [StackTestQuestFlagNot](../quest/stack-test-quest-flag-not.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
