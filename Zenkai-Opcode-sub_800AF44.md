# sub_800AF44

**LOW CONFIDENCE.** No arguments.

## Syntax

```cpp
sub_800AF44()
```

## Remarks

**LOW CONFIDENCE.** No arguments. Allocates an 84-byte object, initializes it via `sub_8001F04(obj, 1)` with vtable `0x8024DB8`, blocks via `GameLoop_ExecuteAndWait`, then performs a large DMA transfer (`0x18000` bytes, ~96KB) to a fixed VRAM-range destination. The DMA size/target strongly suggests a full-screen buffer clear or wipe effect used as a transition — candidate name "ScreenWipeTransition" — but the vtable's own behavior wasn't traced.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x7D        // Step -> sub_800AF44
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
