# SetEntityFollow

Sets one entity to follow another (e.g.

## Syntax

```cpp
SetEntityFollow(charIdx, targetIdx)
```

## Parameters

**charIdx**  
`Integer`  
Follower entity.

**targetIdx**  
`Integer`  
Entity to follow.

## Remarks

Sets one entity to follow another (e.g. party members trailing the player).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(targetIdx)
0x02, 0x38        // Step -> BytecodeVM_SetEntityFollow
```

## See Also

- [Deprecated_CharacterFollow](../character/deprecated-character-follow.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
