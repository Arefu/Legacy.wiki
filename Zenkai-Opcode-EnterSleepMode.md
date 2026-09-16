# EnterSleepMode

No arguments.

## Syntax

```cpp
EnterSleepMode()
```

## Remarks

No arguments. Puts the game into a low-power sleep/wait state — likely used for the GBA's sleep mode when the lid/select combo is triggered, or an idle-timeout screen.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x8A        // Step -> BytecodeVM_EnterSleepMode
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
