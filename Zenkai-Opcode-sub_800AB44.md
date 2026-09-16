# sub_800AB44

**LOW CONFIDENCE.** Pops 3, builds an entity via `sub_80104C0` (attached to the resolved character) and adds it to the entity list.

## Syntax

```cpp
sub_800AB44(charIdx, b, a)
```

## Parameters

**charIdx**  
`Integer`  
Popped last — resolved via `Entity_GetByCharIndex`.

**b**  
`Integer`  
Popped second.

**a**  
`Integer`  
Popped first.

## Remarks

**LOW CONFIDENCE.** Pops 3, builds an entity via `sub_80104C0` (attached to the resolved character) and adds it to the entity list. Candidate: spawning a visual effect attached to a character, not confirmed.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(b)
0x00, N           // PushByte(a)
0x02, 0x5A        // Step -> sub_800AB44
```

## See Also

- [SpawnCharacterEntity](Zenkai-Opcode-SpawnCharacterEntity)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
