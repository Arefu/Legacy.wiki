# BeginCommandBatch

No arguments.

## Syntax

```cpp
BeginCommandBatch()
```

## Remarks

No arguments. Opens a batch so multiple subsequent entity-command opcodes get enqueued together and can execute concurrently rather than one-at-a-time — pair with `CommitCommandBatch`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x3F        // Step -> BytecodeVM_BeginCommandBatch
```

## See Also

- [CommitCommandBatch](../system/commit-command-batch.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
