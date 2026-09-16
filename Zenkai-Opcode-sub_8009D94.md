# sub_8009D94

**LOW CONFIDENCE.** Pops 4 values (resolving two of them as character indices via `Entity_GetByCharIndex`), builds a command via `sub_801094C`, and enqueues it.

## Syntax

```cpp
sub_8009D94(charA, charB, p1, p2)
```

## Parameters

**charA**  
`Integer`  
Popped first.

**charB**  
`Integer`  
Popped second.

**p1**  
`Integer`  
Popped third.

**p2**  
`Integer`  
Popped fourth (last).

## Remarks

**LOW CONFIDENCE.** Pops 4 values (resolving two of them as character indices via `Entity_GetByCharIndex`), builds a command via `sub_801094C`, and enqueues it. Candidate: making one entity look at or attach to another, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charA)
0x00, N           // PushByte(charB)
0x00, N           // PushByte(p1)
0x00, N           // PushByte(p2)
0x02, 0x59        // Step -> sub_8009D94
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
