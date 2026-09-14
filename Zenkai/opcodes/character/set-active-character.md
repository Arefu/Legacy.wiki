# SetActiveCharacter

Sets which character is "active" for the party (and resets related state — see `SetActiveCharacterNoReset` for the variant that doesn't).

## Syntax

```cpp
SetActiveCharacter(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index to make active.

## Remarks

Sets which character is "active" for the party (and resets related state — see `SetActiveCharacterNoReset` for the variant that doesn't). Real ROM usage: the level-up transition sets character 3 active before warping — see the worked example below.

## Examples

From [Intro Sequence Script #2](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts#intro-sequence-script-2):

**ROM Address:** `0x083B831B`

```cpp
0x00, 0x03        // PushByte(3)
0x02, 0x46        // Step -> SetActiveCharacter
```

## See Also

- [SetActiveCharacterNoReset](../character/set-active-character-no-reset.md)
- [PushActiveCharIndex](../character/push-active-char-index.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
