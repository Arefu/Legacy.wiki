# sub_800AEF0

**LOW CONFIDENCE.** Pops 3, looks up a character's sprite id, spawns an entity via `sub_8019F5C` using that sprite, and adds it to the entity list.

## Syntax

```cpp
sub_800AEF0(charIdx, p2, p1)
```

## Parameters

**charIdx**  
`Integer`  
Popped third (last) — used to look up a sprite id via `Character_GetSpriteId`.

**p2**  
`Integer`  
Popped second.

**p1**  
`Integer`  
Popped first.

## Remarks

**LOW CONFIDENCE.** Pops 3, looks up a character's sprite id, spawns an entity via `sub_8019F5C` using that sprite, and adds it to the entity list. Candidate: spawning a visual effect using a character's own sprite (e.g. an afterimage), not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(p2)
0x00, N           // PushByte(p1)
0x02, 0x7C        // Step -> sub_800AEF0
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
