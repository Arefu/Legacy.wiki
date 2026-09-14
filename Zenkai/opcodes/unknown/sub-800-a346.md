# sub_800A346

**LOW CONFIDENCE.** Pops 3 (plus the char index), builds a 28-byte command with vtable `0x8024C04`.

## Syntax

```cpp
sub_800A346(charIdx, c, b, a)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**c**  
`Integer`  
Popped third.

**b**  
`Integer`  
Popped second.

**a**  
`Integer`  
Popped first.

## Remarks

**LOW CONFIDENCE.** Pops 3 (plus the char index), builds a 28-byte command with vtable `0x8024C04`. Purpose unknown.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(c)
0x00, N           // PushByte(b)
0x00, N           // PushByte(a)
0x02, 0x88        // Step -> sub_800A346
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
