# CommitCommandBatch

No arguments.

## Syntax

```cpp
CommitCommandBatch()
```

## Remarks

No arguments. Closes a batch opened by `BeginCommandBatch` and releases it for execution.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x40        // Step -> BytecodeVM_CommitCommandBatch
```

## See Also

- [BeginCommandBatch](../system/begin-command-batch.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
