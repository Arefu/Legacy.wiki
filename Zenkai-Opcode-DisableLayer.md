# DisableLayer

Pops a layer id and disables that background/display layer.

## Syntax

```cpp
DisableLayer(layerId)
```

## Parameters

**layerId**  
`Integer`  
Background/display layer index.

## Remarks

Pops a layer id and disables that background/display layer. Real ROM usage disables layer `2` before a level-up fade-to-white transition (see `sub-800A0AF-example` script). Pair with EnableLayer to bring it back.

## Examples

From [Intro Sequence Script #2](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts#intro-sequence-script-2):

**ROM Address:** `0x083B831B`

```cpp
0x00, 0x02        // PushByte(2)
0x02, 0x18        // Step -> DisableLayer
```

## See Also

- [EnableLayer](Zenkai-Opcode-EnableLayer)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
