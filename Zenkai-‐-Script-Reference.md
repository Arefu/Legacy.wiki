Some functions may not exist across all supported games — improvements and deprecations were made between titles.
Check individual pages for game-specific notes before use.
For help reading existing scripts from the ROM and decoding them back into these function names, see [Example Scripts](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts).

## Node Types

Controls how the VM reads and executes the script stream.

- [PushByte](Zenkai/vm/dispatch-table.md)
- [PushVarint](Zenkai/vm/dispatch-table.md)
- [PushMultiVarint](Zenkai/vm/dispatch-table.md)
- [Step](Zenkai/vm/dispatch-table.md)
- [StackAnd](Zenkai/vm/dispatch-table.md)
- [StackNot](Zenkai/vm/dispatch-table.md)
- [Jump](Zenkai/vm/dispatch-table.md)
- [JumpIfFalse](Zenkai/vm/dispatch-table.md)

## Opcodes

High level game commands executed via the Step node.

### Audio

- [PlayAudio](Zenkai/opcodes/audio/play-audio.md)
- [PlayAudioBlocking](Zenkai/opcodes/audio/play-audio-blocking.md)
- [PlayAudioVolume](Zenkai/opcodes/audio/play-audio-volume.md)
- [PlayMusic](https://github.com/Arefu/Legacy/wiki/PlayMusic)
- [StopAllAudio](Zenkai/opcodes/audio/stop-all-audio.md)
- [StopAudio](Zenkai/opcodes/audio/stop-audio.md)
- [StopMusic](Zenkai/opcodes/audio/stop-music.md)

### Character

- [PushActiveCharIndex](Zenkai/opcodes/character/push-active-char-index.md)
- [PushActiveCharIsTransformed](Zenkai/opcodes/character/push-active-char-is-transformed.md)
- [PushActiveCharName](Zenkai/opcodes/character/push-active-char-name.md)
- [PushActiveCharNameUpper](Zenkai/opcodes/character/push-active-char-name-upper.md)
- [PushActiveCharHP](Zenkai/opcodes/character/push-active-char-hp.md)
- [PushActiveCharMaxHP](Zenkai/opcodes/character/push-active-char-max-hp.md)
- [PushActiveCharEP](Zenkai/opcodes/character/push-active-char-ep.md)
- [PushActiveCharMaxEP](Zenkai/opcodes/character/push-active-char-max-ep.md)
- [PushLevelUpStat1](Zenkai/opcodes/character/push-level-up-stat1.md)
- [PushLevelUpStat2](Zenkai/opcodes/character/push-level-up-stat2.md)
- [PushLevelUpStat3](Zenkai/opcodes/character/push-level-up-stat3.md)
- [SetActiveCharacter](Zenkai/opcodes/character/set-active-character.md)
- [SetActiveCharacterNoReset](Zenkai/opcodes/character/set-active-character-no-reset.md)
- [SetCharacterLevel](Zenkai/opcodes/character/set-character-level.md)
- [SetCharacterTransformation](Zenkai/opcodes/character/set-character-transformation.md)
- [ResetNonActiveSprites](Zenkai/opcodes/visual/reset-non-active-sprites.md)
- [StackGetCharLevel](Zenkai/opcodes/character/stack-get-char-level.md)
- [StackGetCharHP](Zenkai/opcodes/character/stack-get-char-hp.md)
- [StackGetCharEP](Zenkai/opcodes/character/stack-get-char-ep.md)
- [StackGetCharMaxHP](Zenkai/opcodes/character/stack-get-char-max-hp.md)
- [StackGetCharMaxEP](Zenkai/opcodes/character/stack-get-char-max-ep.md)
- [SetCharHP](Zenkai/opcodes/character/set-char-hp.md)
- [SetCharEP](Zenkai/opcodes/character/set-char-ep.md)
- [AddEXP](Zenkai/opcodes/character/add-exp.md)
- [RegisterScouterEntry](Zenkai/opcodes/quest/register-scouter-entry.md)

### Entity

- [CenterCameraOnChar](Zenkai/opcodes/entity/center-camera-on-char.md)
- [DespawnEntity](Zenkai/opcodes/entity/despawn-entity.md)
- [FindCharacterEntity](Zenkai/opcodes/entity/find-character-entity.md)
- [FindEntityByType](Zenkai/opcodes/entity/find-entity-by-type.md)
- [MoveEntityToPosition](Zenkai/opcodes/entity/move-entity-to-position.md)
- [PushEntityPosition](Zenkai/opcodes/entity/push-entity-position.md)
- [SetActiveEntity](Zenkai/opcodes/entity/set-active-entity.md)
- [SetEntityAnimation](Zenkai/opcodes/entity/set-entity-animation.md)
- [SetEntityFacing](Zenkai/opcodes/entity/set-entity-facing.md)
- [SetEntityFollow](Zenkai/opcodes/entity/set-entity-follow.md)
- [SetEntityPosition](Zenkai/opcodes/entity/set-entity-position.md)
- [SpawnItem](Zenkai/opcodes/quest/spawn-item.md)
- [SpawnMapEntity](Zenkai/opcodes/map/spawn-map-entity.md)

### Items

- [PickUpItem](Zenkai/opcodes/quest/pick-up-item.md)
- [RemoveItem](Zenkai/opcodes/quest/remove-item.md)
- [RemoveItems](Zenkai/opcodes/quest/remove-items.md)
- [StackGetItemCount](Zenkai/opcodes/quest/stack-get-item-count.md)

### Map

- [LoadMapWithEntities](Zenkai/opcodes/map/load-map-with-entities.md)
- [LoadMapNoEntities](Zenkai/opcodes/map/load-map-no-entities.md)
- [ReloadMap](Zenkai/opcodes/map/reload-map.md)
- [RestoreMap](Zenkai/opcodes/map/restore-map.md)
- [SetCollisionRect](Zenkai/opcodes/entity/set-collision-rect.md)
- [ClearCollisionRect](Zenkai/opcodes/entity/clear-collision-rect.md)
- [SetMapRestoreFlag](Zenkai/opcodes/map/set-map-restore-flag.md)
- [TriggerMapEvent](Zenkai/opcodes/map/trigger-map-event.md)
- [WarpToMapWithEntities](Zenkai/opcodes/map/warp-to-map-with-entities.md)
- [WarpToMapNoEntities](Zenkai/opcodes/map/warp-to-map-no-entities.md)

### Quest

- [SetQuestFlag](Zenkai/opcodes/quest/set-quest-flag.md)
- [StackTestQuestFlag](Zenkai/opcodes/quest/stack-test-quest-flag.md)
- [StackTestQuestFlagNot](Zenkai/opcodes/quest/stack-test-quest-flag-not.md)

### Stack

- [PushAccumulator](Zenkai/opcodes/stack/push-accumulator.md)
- [StackRand](Zenkai/opcodes/stack/stack-rand.md)
- [StackRandChance](Zenkai/opcodes/stack/stack-rand-chance.md)

### System

- [BeginCommandBatch](Zenkai/opcodes/system/begin-command-batch.md)
- [CommitCommandBatch](Zenkai/opcodes/system/commit-command-batch.md)
- [DisableWorld](Zenkai/opcodes/map/disable-world.md)
- [EnableWorld](Zenkai/opcodes/map/enable-world.md)
- [EnterSleepMode](Zenkai/opcodes/system/enter-sleep-mode.md)
- [PushCurrentWorld](Zenkai/opcodes/map/push-current-world.md)
- [PushCurrentArea](Zenkai/opcodes/map/push-current-area.md)
- [PushCurrentVariant](Zenkai/opcodes/map/push-current-variant.md)
- [ReturnToTitleScreen](Zenkai/opcodes/system/return-to-title-screen.md)
- [WaitFrames](Zenkai/opcodes/timing/wait-frames.md)

### Visual

- [DisableLayer](Zenkai/opcodes/visual/disable-layer.md)
- [EnableLayer](Zenkai/opcodes/visual/enable-layer.md)
- [FadeIn](Zenkai/opcodes/visual/fade-in.md)
- [FadeOut](Zenkai/opcodes/visual/fade-out.md)
- [FadeFromWhite](Zenkai/opcodes/visual/fade-from-white.md)
- [FadeToWhite](Zenkai/opcodes/visual/fade-to-white.md)
- [SetPlayerVisible](Zenkai/opcodes/entity/set-player-visible.md)
- [UploadSpritePalette](Zenkai/opcodes/visual/upload-sprite-palette.md)

### Deprecated

- [Deprecated_CharacterSpecialAttack](Zenkai/opcodes/character/deprecated-character-special-attack.md)
- [Deprecated_CharacterFollow](Zenkai/opcodes/character/deprecated-character-follow.md)
- [Deprecated_ShowImage](Zenkai/opcodes/visual/deprecated-show-image.md)

### Unknown

- sub_80093A4
- sub_80093B6
- sub_80093C8
- sub_80093DA
- sub_80093EE
- sub_8009402
- sub_8009416
- sub_8009628
- sub_8009710
- sub_8009728
- [sub_800977A](Zenkai/opcodes/unknown/sub-800977-a.md)
- [sub_8009B94](Zenkai/opcodes/unknown/sub-8009-b94.md)
- [sub_8009BBC](Zenkai/opcodes/unknown/sub-8009-bbc.md)
- sub_8009CC4
- [sub_8009D4A](Zenkai/opcodes/unknown/sub-8009-d4-a.md)
- [sub_800A044](Zenkai/opcodes/unknown/sub-800-a044.md)
- [sub_800A09A](Zenkai/opcodes/unknown/sub-800-a09-a.md)
- [sub_800A44E](Zenkai/opcodes/unknown/sub-800-a44-e.md)
- [sub_800A622](Zenkai/opcodes/unknown/sub-800-a622.md)
- [sub_800A638](Zenkai/opcodes/unknown/sub-800-a638.md)
- [sub_8009688](Zenkai/opcodes/unknown/sub-8009688.md)
- sub_800A9B6
- sub_800AA10
- sub_800AA34
- sub_800AA58
- sub_800AA7C
- [sub_800AC00](Zenkai/opcodes/unknown/sub-800-ac00.md)
- [sub_8009D94](Zenkai/opcodes/unknown/sub-8009-d94.md)
- [sub_800AB44](Zenkai/opcodes/unknown/sub-800-ab44.md)
- sub_800A9DA
- [sub_800A49A](Zenkai/opcodes/unknown/sub-800-a49-a.md)
- [sub_800A526](Zenkai/opcodes/unknown/sub-800-a526.md)
- [sub_800A572](Zenkai/opcodes/unknown/sub-800-a572.md)
- [sub_800A158](Zenkai/opcodes/unknown/sub-800-a158.md)
- [sub_800A210](Zenkai/opcodes/unknown/sub-800-a210.md)
- [sub_800A4DA](Zenkai/opcodes/unknown/sub-800-a4-da.md)
- [sub_800AC5C](Zenkai/opcodes/unknown/sub-800-ac5-c.md)
- [sub_800ACAC](Zenkai/opcodes/unknown/sub-800-acac.md)
- [sub_800ACEA](Zenkai/opcodes/unknown/sub-800-acea.md)
- sub_800AAC6
- [sub_800AE76](Zenkai/opcodes/unknown/sub-800-ae76.md)
- sub_800AEB8
- sub_800AEC8
- [sub_800A850](Zenkai/opcodes/unknown/sub-800-a850.md)
- [sub_800A89E](Zenkai/opcodes/unknown/sub-800-a89-e.md)
- sub_8009840
- [sub_800AD3E](Zenkai/opcodes/unknown/sub-800-ad3-e.md)
- [sub_800A004](Zenkai/opcodes/unknown/sub-800-a004.md)
- [sub_800AEF0](Zenkai/opcodes/unknown/sub-800-aef0.md)
- [sub_800AF44](Zenkai/opcodes/unknown/sub-800-af44.md)
- sub_800AFC2
- [sub_800AFD4](Zenkai/opcodes/unknown/sub-800-afd4.md)
- [sub_800A276](Zenkai/opcodes/unknown/sub-800-a276.md)
- [sub_800A2C2](Zenkai/opcodes/unknown/sub-800-a2-c2.md)
- [sub_800A346](Zenkai/opcodes/unknown/sub-800-a346.md)
- [sub_800A3A2](Zenkai/opcodes/unknown/sub-800-a3-a2.md)
- [sub_8009F3C](Zenkai/opcodes/unknown/sub-8009-f3-c.md)
- [sub_800A1B4](Zenkai/opcodes/unknown/sub-800-a1-b4.md)
