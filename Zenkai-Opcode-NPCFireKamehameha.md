# NPCFireKamehameha

Makes a character fire a Kamehameha.

## Syntax

```cpp
NPCFireKamehameha(charIdx, frames)
```

## Parameters

**charIdx**  
`Integer`  
Must exist on the current map (0 is the player). The character firing the Kamehameha.

**frames**  
`Integer`  
How long the attack lasts, in frames. The beam fires 8 frames in and ends at `frames`, so a value of 8 or less fires nothing. The game uses 140.

## Remarks

The character plays the charge animation, then the beam fires 8 frames in and lasts until `frames` runs out. Tested in-game: `NPCFireKamehameha(0, 140)` fires a Kamehameha and `NPCFireKamehameha(0, 5)` shows no beam. The attack itself is fixed; only the duration changes.

The beam goes in the direction the character is facing, so set that first with [SetEntityFacing](Zenkai-Opcode-SetEntityFacing), in the same batch:

```cpp
BeginCommandBatch();
SetEntityFacing(0, 2);
NPCFireKamehameha(0, 140);
CommitCommandBatch();
WaitFrames(160);
```

The game uses `(28, 140)` for an enemy and `(0, 140)` for the player in Zone 10 Area 20.

It is the beam counterpart of [NPCFireKiBlast](Zenkai-Opcode-NPCFireKiBlast) and [NPCFireBigBangAtEntity](Zenkai-Opcode-NPCFireBigBangAtEntity).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x00, N           // PushByte(frames)
0x02, 0x89        // Step -> NPCFireKamehameha
```

## See Also

- [NPCFireKiBlast](Zenkai-Opcode-NPCFireKiBlast)
- [NPCFireBigBangAtEntity](Zenkai-Opcode-NPCFireBigBangAtEntity)
- [SetEntityFacing](Zenkai-Opcode-SetEntityFacing)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
