# PushLevelUpStat2

Second of three level-up stat values.

## Syntax

```cpp
PushLevelUpStat2()
```

## Remarks

Pushes a stat value related to the pending level-up onto the VM stack.

Second of three level-up stat values.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x84        // Step -> BytecodeVM_PushLevelUpStat2
```

## See Also

- [PushLevelUpStat1](../character/push-level-up-stat1.md)
- [PushLevelUpStat3](../character/push-level-up-stat3.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
