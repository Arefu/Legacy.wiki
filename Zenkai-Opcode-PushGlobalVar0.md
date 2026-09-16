# PushGlobalVar0

Pushes a persistent global word (slot 0 of 3).

## Syntax

```cpp
PushGlobalVar0()
```

## Remarks

Pushes the global slot `dword_3001FB4` onto the VM stack.

Pushes a persistent global word (slot 0 of 3). These three globals are shared VM-wide scratch storage — not per-script, not per-save — so treat them as a tiny set of engine-wide variables.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x01        // Step -> BytecodeVM_PushGlobalVar0
```

## See Also

- [PushGlobalVar1](Zenkai-Opcode-PushGlobalVar1)
- [PushGlobalVar2](Zenkai-Opcode-PushGlobalVar2)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
