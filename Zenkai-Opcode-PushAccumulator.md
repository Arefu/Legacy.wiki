# PushAccumulator

Pushes the value most recently left in the VM accumulator register onto the stack.

## Syntax

```cpp
PushAccumulator()
```

## Remarks

Pushes the VM accumulator value onto the VM stack.

Pushes the value most recently left in the VM accumulator register onto the stack. Used internally by the compiler/toolchain that emitted these scripts more than it is likely to be hand-authored.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x00        // Step -> BytecodeVM_PushAccumulator
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
