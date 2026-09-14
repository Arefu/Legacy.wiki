# sub_8009BBC

**LOW CONFIDENCE.** Identical shape to `sub_8009B94`, vtable `0x8024778` instead.

## Syntax

```cpp
sub_8009BBC(param)
```

## Parameters

**param**  
`Integer`  
Single popped value.

## Remarks

**LOW CONFIDENCE.** Identical shape to `sub_8009B94`, vtable `0x8024778` instead. Used in a real ROM script (Intro Sequence #2) with argument `120` right after a map warp — plausibly a post-warp fade or wait, but not confirmed.

## Examples

From [Intro Sequence Script #2](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts#intro-sequence-script-2), right after the WarpToMapNoEntities call:

**ROM Address:** `0x083B831B`

```cpp
0x00, 0x78        // PushByte(120)
0x02, 0x2B        // Step -> sub_8009BBC
```

## See Also

- [sub_8009B94](../unknown/sub-8009-b94.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
