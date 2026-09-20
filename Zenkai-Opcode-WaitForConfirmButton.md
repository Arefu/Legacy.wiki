# WaitForConfirmButton

**LOW CONFIDENCE.** No arguments.

## Syntax

```cpp
WaitForConfirmButton()
```

## Remarks

**LOW CONFIDENCE.** No arguments. Allocates a small command object pointing at a *fixed* table slot (`dword_8025B98[60]`, i.e. entry #60 of some hardcoded jump table) and blocks via `GameLoop_ExecuteAndWait`. Looks like it opens one specific, hardcoded screen or menu — which one is unknown without correlating in-game against a script that calls this opcode.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x43        // Step -> WaitForConfirmButton
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
