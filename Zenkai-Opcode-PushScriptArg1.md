# PushScriptArg1

Second word of the caller-supplied VM context.

## Syntax

```cpp
PushScriptArg1()
```

## Remarks

Pushes `*(g_VMContextPtr+4)` onto the VM stack.

Second word of the caller-supplied VM context. See PushScriptArg0.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x05        // Step -> BytecodeVM_PushScriptArg1
```

## See Also

- [PushScriptArg0](Zenkai-Opcode-PushScriptArg0)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
