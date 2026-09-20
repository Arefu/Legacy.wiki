# WaitFramesSimple

**LOW CONFIDENCE.** Pops 1, builds a command with vtable `unk_8023D2C` and blocks via `GameLoop_ExecuteAndWait`.

## Syntax

```cpp
WaitFramesSimple(param)
```

## Parameters

**param**  
`Integer`  
Popped — passed as a payload word to the command object.

## Remarks

**LOW CONFIDENCE.** Pops 1, builds a command with vtable `unk_8023D2C` and blocks via `GameLoop_ExecuteAndWait`. Candidate: a blocking message box taking a single parameter (perhaps a string/message id), but not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(param)
0x02, 0x44        // Step -> WaitFramesSimple
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
