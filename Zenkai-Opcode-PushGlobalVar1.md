# PushGlobalVar1

Second of three persistent global scratch words.

## Syntax

```cpp
PushGlobalVar1()
```

## Remarks

Pushes the global slot `dword_3001FB8` onto the VM stack.

Second of three persistent global scratch words. See PushGlobalVar0.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x02        // Step -> BytecodeVM_PushGlobalVar1
```

## See Also

- [PushGlobalVar0](Zenkai-Opcode-PushGlobalVar0)
- [PushGlobalVar2](Zenkai-Opcode-PushGlobalVar2)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
