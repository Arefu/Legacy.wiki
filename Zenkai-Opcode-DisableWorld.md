# DisableWorld

Disables a world (likely gating it from selection/travel until re-enabled) — pairs with `Bytecode_EnableWorld`.

## Syntax

```cpp
DisableWorld(worldId)
```

## Parameters

**worldId**  
`Integer`  
World id.

## Remarks

Disables a world (likely gating it from selection/travel until re-enabled) — pairs with `Bytecode_EnableWorld`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(worldId)
0x02, 0x7A        // Step -> Bytecode_DisableWorld
```

## See Also

- [EnableWorld](Zenkai-Opcode-EnableWorld)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
