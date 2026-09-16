# EnableLayer

Pops a layer id and re-enables a previously disabled background/display layer.

## Syntax

```cpp
EnableLayer(layerId)
```

## Parameters

**layerId**  
`Integer`  
Background/display layer index.

## Remarks

Pops a layer id and re-enables a previously disabled background/display layer.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(layerId)
0x02, 0x19        // Step -> BytecodeVM_EnableLayer
```

## See Also

- [DisableLayer](Zenkai-Opcode-DisableLayer)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
