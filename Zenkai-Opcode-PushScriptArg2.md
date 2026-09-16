# PushScriptArg2

Third word of the caller-supplied VM context.

## Syntax

```cpp
PushScriptArg2()
```

## Remarks

Pushes `*(g_VMContextPtr+8)` onto the VM stack.

Third word of the caller-supplied VM context. See PushScriptArg0.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x06        // Step -> BytecodeVM_PushScriptArg2
```

## See Also

- [PushScriptArg0](Zenkai-Opcode-PushScriptArg0)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
