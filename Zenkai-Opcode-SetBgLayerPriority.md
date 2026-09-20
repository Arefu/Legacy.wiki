# SetBgLayerPriority

**LOW CONFIDENCE.** Pops 2 and calls `sub_80062C0(g_MapRenderer, a, b)` — a map-renderer parameter setter.

## Syntax

```cpp
SetBgLayerPriority(a, b)
```

## Parameters

**a**  
`Integer`  
Popped first.

**b**  
`Integer`  
Popped second.

## Remarks

**LOW CONFIDENCE.** Pops 2 and calls `sub_80062C0(g_MapRenderer, a, b)` — a map-renderer parameter setter. Candidate: scroll speed or a palette-fade parameter, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(a)
0x00, N           // PushByte(b)
0x02, 0x4E        // Step -> SetBgLayerPriority
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
