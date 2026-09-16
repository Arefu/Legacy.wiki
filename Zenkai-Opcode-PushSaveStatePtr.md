# PushSaveStatePtr

No arguments.

## Syntax

```cpp
PushSaveStatePtr()
```

## Remarks

Pushes a pointer to `g_SaveState` onto the VM stack.

No arguments. Pushes a raw pointer to the global save-state struct — presumably paired with other opcodes (or an extension you add) that read/write specific save fields by offset.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x81        // Step -> BytecodeVM_PushSaveStatePtr
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
