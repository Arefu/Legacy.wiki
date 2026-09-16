# FadeIn

Fades the screen in from black over the given number of frames — pairs with `FadeOut`.

## Syntax

```cpp
FadeIn(frames)
```

## Parameters

**frames**  
`Integer`  
Duration of the fade, in frames.

## Remarks

Fades the screen in from black over the given number of frames — pairs with `FadeOut`.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(frames)
0x02, 0x55        // Step -> BytecodeVM_FadeIn
```

## See Also

- [FadeOut](Zenkai-Opcode-FadeOut)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
