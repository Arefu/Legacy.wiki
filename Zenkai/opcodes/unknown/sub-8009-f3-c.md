# sub_8009F3C

**LOW CONFIDENCE.** Pops 2, builds an entity command using vtable slot `dword_8025500[15]` (index 15 of a vtable array shared with other opcodes in this range) and 1 payload word.

## Syntax

```cpp
sub_8009F3C(charIdx, value)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**value**  
`Integer`  
Popped first.

## Remarks

**LOW CONFIDENCE.** Pops 2, builds an entity command using vtable slot `dword_8025500[15]` (index 15 of a vtable array shared with other opcodes in this range) and 1 payload word. Purpose unknown.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(value)
0x02, 0x8C        // Step -> sub_8009F3C
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
