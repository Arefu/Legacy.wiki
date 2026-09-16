# GetActiveEntityContext

No arguments.

## Syntax

```cpp
GetActiveEntityContext()
```

## Remarks

Pushes a fixed context pointer (`0x30020F4`) onto the VM stack.

No arguments. Sets and returns `g_ActiveEntityContext` to a fixed EWRAM address rather than allocating — effectively (re)initializing a well-known scratch context struct used by other entity opcodes.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x77        // Step -> BytecodeVM_GetActiveEntityContext
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
