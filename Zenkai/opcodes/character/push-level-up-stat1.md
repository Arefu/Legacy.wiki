# PushLevelUpStat1

Pushes the first of three level-up stat values — used for interpolated dialog text announcing stat increases.

## Syntax

```cpp
PushLevelUpStat1()
```

## Remarks

Pushes a stat value related to the pending level-up onto the VM stack.

Pushes the first of three level-up stat values — used for interpolated dialog text announcing stat increases.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x83        // Step -> BytecodeVM_PushLevelUpStat1
```

## See Also

- [PushLevelUpStat2](../character/push-level-up-stat2.md)
- [PushLevelUpStat3](../character/push-level-up-stat3.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
