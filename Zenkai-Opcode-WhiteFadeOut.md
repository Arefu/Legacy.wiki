# WhiteFadeOut

**LOW CONFIDENCE.** Pops 1 value, allocates a 12-byte async command object with vtable `0x802545C`, and blocks via `GameLoop_ExecuteAndWait`.

## Syntax

```cpp
WhiteFadeOut(param)
```

## Parameters

**param**  
`Integer`  
Single popped value, stored into the command object and passed to its vtable.

## Remarks

**LOW CONFIDENCE.** Pops 1 value, allocates a 12-byte async command object with vtable `0x802545C`, and blocks via `GameLoop_ExecuteAndWait`. Sibling of `sub_8009BBC` (identical shape, different vtable). The vtable's update function wasn't traced, so the actual on-screen effect (likely a modal UI element or cutscene beat) is unconfirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(param)
0x02, 0x2B        // Step -> WhiteFadeOut
```

## See Also

- [WhiteFlash](Zenkai-Opcode-WhiteFlash)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
