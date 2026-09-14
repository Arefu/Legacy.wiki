# FadeFromWhite

Fades in from a white screen over the given number of frames — pairs with `FadeToWhite`.

## Syntax

```cpp
FadeFromWhite(frames)
```

## Parameters

**frames**  
`Integer`  
Duration of the fade, in frames.

## Remarks

Fades in from a white screen over the given number of frames — pairs with `FadeToWhite`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(frames)
0x02, 0x29        // Step -> BytecodeVM_FadeFromWhite
```

## See Also

- [FadeToWhite](../visual/fade-to-white.md)
- [FadeIn](../visual/fade-in.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
