# sub_800A526

**LOW CONFIDENCE.** Pops 3, builds an entity command with vtable `0x8024BF0` (same vtable as `sub_800A49A`) and 2 payload words.

## Syntax

```cpp
sub_800A526(charIdx, y, x)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**y**  
`Integer`  
Popped second.

**x**  
`Integer`  
Popped first.

## Remarks

**LOW CONFIDENCE.** Pops 3, builds an entity command with vtable `0x8024BF0` (same vtable as `sub_800A49A`) and 2 payload words. Candidate: setting an entity's velocity, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(y)
0x00, N           // PushByte(x)
0x02, 0x5E        // Step -> sub_800A526
```

## See Also

- [sub_800A49A](Zenkai-Opcode-sub_800A49A)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
