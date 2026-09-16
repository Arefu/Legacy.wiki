# sub_800A004

**LOW CONFIDENCE.** Pops 2, builds an entity command with vtable `unk_8025ED4` and 1 payload word.

## Syntax

```cpp
sub_800A004(charIdx, value)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**value**  
`Integer`  
Popped first.

## Remarks

**LOW CONFIDENCE.** Pops 2, builds an entity command with vtable `unk_8025ED4` and 1 payload word. Purpose unknown.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(value)
0x02, 0x79        // Step -> sub_800A004
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
