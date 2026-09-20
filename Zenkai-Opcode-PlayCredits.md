# PlayCredits

Plays the credits.

## Syntax

```cpp
PlayCredits()
```

## Remarks

Tested in-game: it goes to the credits. The credits take over the whole screen and the script waits until they finish. Video memory is then cleared, so reload the map afterwards if the game is to carry on:

```cpp
FadeOut(60);
PlayCredits();
ReloadMap();
```

The game calls it after a long fade in Zone 4 Area 5, followed by a story flag:

```cpp
FadeOut(300);
PlayCredits();
SetStoryFlag(196);
```

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x7D        // Step -> PlayCredits
```

## See Also

- [ReturnToTitleScreen](Zenkai-Opcode-ReturnToTitleScreen)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
