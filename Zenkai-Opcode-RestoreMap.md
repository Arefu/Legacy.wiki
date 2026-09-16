# RestoreMap

Restores the current map to its previously saved state (see `SetMapRestoreFlag`).

## Syntax

```cpp
RestoreMap()
```

## Remarks

Restores the current map to its previously saved state (see `SetMapRestoreFlag`).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x25        // Step -> BytecodeVM_RestoreMap
```

## See Also

- [SetMapRestoreFlag](Zenkai-Opcode-SetMapRestoreFlag)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
