# PushGlobalVar2

Third of three persistent global scratch words.

## Syntax

```cpp
PushGlobalVar2()
```

## Remarks

Pushes the global slot `dword_3001FBC` onto the VM stack.

Third of three persistent global scratch words. See PushGlobalVar0.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x03        // Step -> BytecodeVM_PushGlobalVar2
```

## See Also

- [PushGlobalVar0](../stack/push-global-var0.md)
- [PushGlobalVar1](../stack/push-global-var1.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
