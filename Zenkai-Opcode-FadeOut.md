# FadeOut

Fades the screen to black over the given number of frames.

## Syntax

```cpp
FadeOut(frames)
```

## Parameters

**frames**  
`Integer`  
Duration of the fade, in frames.

## Remarks

Fades the screen to black over the given number of frames. Real ROM usage: the Intro Sequence fades out over 240 frames after a 180-frame wait — see the worked example below.

## Examples

From [Intro Sequence Script #1](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts#intro-sequence-script-1) — after a 180-frame wait:

**ROM Address:** `0x083B827B`

```cpp
0x00, 0xF0        // PushByte(240)
0x02, 0x28        // Step -> FadeOut
```

## See Also

- [FadeIn](Zenkai-Opcode-FadeIn)
- [FadeToWhite](Zenkai-Opcode-FadeToWhite)
- [FadeFromWhite](Zenkai-Opcode-FadeFromWhite)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
