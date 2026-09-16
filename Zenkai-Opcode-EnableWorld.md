# EnableWorld

Enables a previously disabled world.

## Syntax

```cpp
EnableWorld(worldId)
```

## Parameters

**worldId**  
`Integer`  
World id.

## Remarks

Enables a previously disabled world. Pairs with `Bytecode_DisableWorld`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(worldId)
0x02, 0x7B        // Step -> Bytecode_EnableWorld
```

## See Also

- [DisableWorld](Zenkai-Opcode-DisableWorld)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
