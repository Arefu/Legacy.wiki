# StackRand

Pops the upper bound and pushes a random value below it.

## Syntax

```cpp
StackRand(max)
```

## Parameters

**max**  
`Integer`  
Exclusive upper bound.

## Remarks

Pushes a random integer in `[0, max)` onto the VM stack.

Pops the upper bound and pushes a random value below it. Use with `JumpIfFalse`/comparisons for branching scripts (e.g. random encounter chance).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(max)
0x02, 0x11        // Step -> BytecodeVM_StackRand
```

## See Also

- [StackRandChance](../stack/stack-rand-chance.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
