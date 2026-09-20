# FindPlayerEntity

Looks up the player entity (entity kind 16) in the entity list. The result is discarded and nothing is pushed on the stack, so on its own this has no visible effect.

## Syntax

```cpp
FindPlayerEntity()
```

## Remarks

Tested in-game: calling it changes nothing. The game's boss-fight scripts call it just before [AddEXP](Zenkai-Opcode-AddEXP), for example:

```cpp
FindPlayerEntity();
AddEXP(1500);
```

`AddEXP` takes only the amount and always gives the EXP to the active party character, so the lookup does not affect who receives it.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x58        // Step -> FindPlayerEntity
```

## See Also

- [AddEXP](Zenkai-Opcode-AddEXP)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
