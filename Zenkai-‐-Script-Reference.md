Some functions may not exist across all supported games — improvements and deprecations were made between titles.
Check individual pages for game-specific notes before use.

For help reading existing scripts from the ROM and decoding them back into these function names, see [Example Scripts](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts/_edit).

## Node Types

Controls how the VM reads and executes the script stream.

- [PushByte](node-types/push-byte.md)
- [PushVarint](node-types/push-varint.md)
- [PushMultiVarint](node-types/push-multi-varint.md)
- [Step](node-types/step.md)
- [StackAnd](node-types/stack-and.md)
- [StackNot](node-types/stack-not.md)
- [Jump](node-types/jump.md)
- [JumpIfFalse](node-types/jump-if-false.md)

## Opcodes

High level game commands executed via the Step node.

### Map

- [LoadMapWithEntities](opcodes/map/load-map-with-entities.md)
- [LoadMapNoEntities](opcodes/map/load-map-no-entities.md)
- [WarpToMap](opcodes/map/warp-to-map.md)
- [ReloadMap](opcodes/map/reload-map.md)

### Audio

- [PlayMusic](opcodes/audio/play-music.md)
- [StopMusic](opcodes/audio/stop-music.md)
- [PlayAudio](opcodes/audio/play-audio.md)
- [StopAudio](opcodes/audio/stop-audio.md)

### Character

- [SetActiveCharacter](opcodes/character/set-active-character.md)
- [SetCharacterLevel](opcodes/character/set-character-level.md)

### Quest

- [SetQuestFlag](opcodes/quest/set-quest-flag.md)
- [TestQuestFlag](opcodes/quest/test-quest-flag.md)

### Visual

- [FadeIn](opcodes/visual/fade-in.md)
- [UploadSpritePalette](opcodes/visual/upload-sprite-palette.md)
- [SetPlayerVisible](opcodes/visual/set-player-visible.md)
