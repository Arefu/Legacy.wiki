# UploadSpritePalette

No arguments.

## Syntax

```cpp
UploadSpritePalette()
```

## Remarks

No arguments. Copies the sprite palette to VRAM via DMA — typically called right after a fade so the new palette doesn't "pop" mid-transition.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x2D        // Step -> BytecodeVM_UploadSpritePalette
```

## See Also

- [FadeOut](Zenkai-Opcode-FadeOut)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
