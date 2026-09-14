# SetActiveEntity

Sets the given entity as the "active" one for subsequent implicit-target opcodes.

## Syntax

```cpp
SetActiveEntity(entityHandle)
```

## Parameters

**entityHandle**  
`Integer`  
Entity handle/index.

## Remarks

Sets the given entity as the "active" one for subsequent implicit-target opcodes.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(entityHandle)
0x02, 0x21        // Step -> BytecodeVM_SetActiveEntity
```

## See Also

- [CenterCameraOnChar](../entity/center-camera-on-char.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
