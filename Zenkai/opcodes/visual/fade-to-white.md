# FadeToWhite

Fades the screen to white over the given number of frames — used for the level-up transition in the real ROM example below.

## Syntax

```cpp
FadeToWhite(frames)
```

## Parameters

**frames**  
`Integer`  
Duration of the fade, in frames.

## Remarks

Fades the screen to white over the given number of frames — used for the level-up transition in the real ROM example below.

## Examples

From [Intro Sequence Script #2](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts#intro-sequence-script-2):

**ROM Address:** `0x083B831B`

```cpp
0x00, 0x78        // PushByte(120)
0x02, 0x2A        // Step -> FadeToWhite
```

## See Also

- [FadeFromWhite](../visual/fade-from-white.md)
- [FadeOut](../visual/fade-out.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
