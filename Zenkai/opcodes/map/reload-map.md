# ReloadMap

No arguments.

## Syntax

```cpp
ReloadMap()
```

## Remarks

No arguments. Reloads the current map from scratch (as opposed to `RestoreMap`'s state-preserving reload).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x4A        // Step -> BytecodeVM_ReloadMap
```

## See Also

- [RestoreMap](../map/restore-map.md)
- [SetMapRestoreFlag](../map/set-map-restore-flag.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
