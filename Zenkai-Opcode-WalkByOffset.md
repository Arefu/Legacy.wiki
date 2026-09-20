# WalkByOffset

Makes an entity walk a distance from where it currently stands, with its walk animation.

## Syntax

```cpp
WalkByOffset(charIdx, otherChar, offX, offY)
```

## Parameters

**charIdx**  
`Integer`  
Must exist on the current map. The entity that walks.

**otherChar**  
`Integer`  
Ignored. The game always passes 0; any value gives the same result (tested in-game).

**offX**  
`Integer`  
Distance to walk sideways from where it stands, in pixels. Positive is right, negative is left.

**offY**  
`Integer`  
Distance to walk vertically from where it stands, in pixels. Positive is down, negative is up.

## Remarks

Tested in-game: `WalkByOffset(54, 0, 0, 100)` walks 100 pixels down and `WalkByOffset(7, 0, 100, 0)` walks 100 pixels right. Unlike [WalkToPosition](Zenkai-Opcode-WalkToPosition) the target is relative, so you do not need to know the entity's position.

The entity faces the way it walks and returns to its idle pose when it arrives (tested in-game: right, left, up and down). With an offset of `(0, 0)` there is nowhere to walk, so it just returns to idle facing right. The game does exactly that just before some NPCs despawn (Zone 4 Areas 85, 87, 97 and 99):

```cpp
SetStoryFlag(39);
WalkByOffset(51, 0, 0, 0);
DespawnEntity(51);
PlayAudio(22);
```

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(otherChar)
0x00, N           // PushByte(offX)
0x00, N           // PushByte(offY)
0x02, 0x59        // Step -> WalkByOffset
```

## See Also

- [WalkToPosition](Zenkai-Opcode-WalkToPosition)
- [GlideToPosition](Zenkai-Opcode-GlideToPosition)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
