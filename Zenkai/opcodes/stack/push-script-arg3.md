# PushScriptArg3

Fourth word of the caller-supplied VM context.

## Syntax

```cpp
PushScriptArg3()
```

## Remarks

Pushes `*(g_VMContextPtr+12)` onto the VM stack.

Fourth word of the caller-supplied VM context. See PushScriptArg0.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x07        // Step -> BytecodeVM_PushScriptArg3
```

## See Also

- [PushScriptArg0](../stack/push-script-arg0.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
