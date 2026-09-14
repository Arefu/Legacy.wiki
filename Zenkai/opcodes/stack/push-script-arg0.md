# PushScriptArg0

Pushes the first word of the caller-supplied VM context (the 4-word `ctx` pointer passed into `BytecodeVM_ExecuteScript`).

## Syntax

```cpp
PushScriptArg0()
```

## Remarks

Pushes `*(g_VMContextPtr+0)` onto the VM stack.

Pushes the first word of the caller-supplied VM context (the 4-word `ctx` pointer passed into `BytecodeVM_ExecuteScript`). This is how a script reads arguments handed to it by whatever triggered it (e.g. the entity/interaction that invoked a dialog-attached script). See `DBZKit/Dialog_Format.md` for how dialog mode-0 script entries receive their context.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x04        // Step -> BytecodeVM_PushScriptArg0
```

## See Also

- [PushScriptArg1](../stack/push-script-arg1.md)
- [PushScriptArg2](../stack/push-script-arg2.md)
- [PushScriptArg3](../stack/push-script-arg3.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
