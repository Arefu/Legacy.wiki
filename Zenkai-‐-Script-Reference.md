Some functions may not exist across all supported games — improvements and deprecations were made between titles.
Check individual pages for game-specific notes before use.
For help reading existing scripts from the ROM and decoding them back into these function names, see [Example Scripts](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts).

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

### Audio

- [PlayAudio](audio/play-audio.md)
- [PlayAudioBlocking](audio/play-audio-blocking.md)
- [PlayAudioVolume](audio/play-audio-volume.md)
- [PlayMusic](https://github.com/Arefu/Legacy/wiki/PlayMusic)
- [StopAllAudio](audio/stop-all-audio.md)
- [StopAudio](audio/stop-audio.md)
- [StopMusic](audio/stop-music.md)

### Character

- [PushActiveCharIndex](character/push-active-char-index.md)
- [PushActiveCharIsTransformed](character/push-active-char-is-transformed.md)
- [PushActiveCharName](character/push-active-char-name.md)
- [PushActiveCharNameUpper](character/push-active-char-name-upper.md)
- [PushActiveCharHP](character/push-active-char-hp.md)
- [PushActiveCharMaxHP](character/push-active-char-max-hp.md)
- [PushActiveCharEP](character/push-active-char-ep.md)
- [PushActiveCharMaxEP](character/push-active-char-max-ep.md)
- [PushLevelUpStat1](character/push-level-up-stat1.md)
- [PushLevelUpStat2](character/push-level-up-stat2.md)
- [PushLevelUpStat3](character/push-level-up-stat3.md)
- [SetActiveCharacter](character/set-active-character.md)
- [SetActiveCharacterNoReset](character/set-active-character-no-reset.md)
- [SetCharacterLevel](character/set-character-level.md)
- [SetCharacterTransformation](character/set-character-transformation.md)
- [ResetNonActiveSprites](character/reset-non-active-sprites.md)
- [StackGetCharLevel](character/stack-get-char-level.md)
- [StackGetCharHP](character/stack-get-char-hp.md)
- [StackGetCharEP](character/stack-get-char-ep.md)
- [StackGetCharMaxHP](character/stack-get-char-max-hp.md)
- [StackGetCharMaxEP](character/stack-get-char-max-ep.md)
- [SetCharHP](character/set-char-hp.md)
- [SetCharEP](character/set-char-ep.md)
- [AddEXP](character/add-exp.md)
- [RegisterScouterEntry](character/register-scouter-entry.md)

### Entity

- [CenterCameraOnChar](entity/center-camera-on-char.md)
- [DespawnEntity](entity/despawn-entity.md)
- [FindCharacterEntity](entity/find-character-entity.md)
- [FindEntityByType](entity/find-entity-by-type.md)
- [MoveEntityToPosition](entity/move-entity-to-position.md)
- [PushEntityPosition](entity/push-entity-position.md)
- [SetActiveEntity](entity/set-active-entity.md)
- [SetEntityAnimation](entity/set-entity-animation.md)
- [SetEntityFacing](entity/set-entity-facing.md)
- [SetEntityFollow](entity/set-entity-follow.md)
- [SetEntityPosition](entity/set-entity-position.md)
- [SpawnItem](entity/spawn-item.md)
- [SpawnMapEntity](entity/spawn-map-entity.md)

### Items

- [PickUpItem](items/pick-up-item.md)
- [RemoveItem](items/remove-item.md)
- [RemoveItems](items/remove-items.md)
- [StackGetItemCount](items/stack-get-item-count.md)

### Map

- [LoadMapWithEntities](map/load-map-with-entities.md)
- [LoadMapNoEntities](map/load-map-no-entities.md)
- [ReloadMap](map/reload-map.md)
- [RestoreMap](map/restore-map.md)
- [SetCollisionRect](map/set-collision-rect.md)
- [ClearCollisionRect](map/clear-collision-rect.md)
- [SetMapRestoreFlag](map/set-map-restore-flag.md)
- [TriggerMapEvent](map/trigger-map-event.md)
- [WarpToMapWithEntities](map/warp-to-map-with-entities.md)
- [WarpToMapNoEntities](map/warp-to-map-no-entities.md)

### Quest

- [SetQuestFlag](quest/set-quest-flag.md)
- [StackTestQuestFlag](quest/stack-test-quest-flag.md)
- [StackTestQuestFlagNot](quest/stack-test-quest-flag-not.md)

### Stack

- [PushAccumulator](stack/push-accumulator.md)
- [StackRand](stack/stack-rand.md)
- [StackRandChance](stack/stack-rand-chance.md)

### System

- [BeginCommandBatch](system/begin-command-batch.md)
- [CommitCommandBatch](system/commit-command-batch.md)
- [DisableWorld](system/disable-world.md)
- [EnableWorld](system/enable-world.md)
- [EnterSleepMode](system/enter-sleep-mode.md)
- [PushCurrentWorld](system/push-current-world.md)
- [PushCurrentArea](system/push-current-area.md)
- [PushCurrentVariant](system/push-current-variant.md)
- [ReturnToTitleScreen](system/return-to-title-screen.md)
- [WaitFrames](system/wait-frames.md)

### Visual

- [DisableLayer](visual/disable-layer.md)
- [EnableLayer](visual/enable-layer.md)
- [FadeIn](visual/fade-in.md)
- [FadeOut](visual/fade-out.md)
- [FadeFromWhite](visual/fade-from-white.md)
- [FadeToWhite](visual/fade-to-white.md)
- [SetPlayerVisible](visual/set-player-visible.md)
- [UploadSpritePalette](visual/upload-sprite-palette.md)

### Deprecated

- [Deprecated_CharacterSpecialAttack](deprecated/character-special-attack.md)
- [Deprecated_CharacterFollow](deprecated/character-follow.md)
- [Deprecated_ShowImage](deprecated/show-image.md)

### Unknown

- [sub_80093A4](unknown/sub-80093A4.md)
- [sub_80093B6](unknown/sub-80093B6.md)
- [sub_80093C8](unknown/sub-80093C8.md)
- [sub_80093DA](unknown/sub-80093DA.md)
- [sub_80093EE](unknown/sub-80093EE.md)
- [sub_8009402](unknown/sub-8009402.md)
- [sub_8009416](unknown/sub-8009416.md)
- [sub_8009628](unknown/sub-8009628.md)
- [sub_8009710](unknown/sub-8009710.md)
- [sub_8009728](unknown/sub-8009728.md)
- [sub_800977A](unknown/sub-800977A.md)
- [sub_8009B94](unknown/sub-8009B94.md)
- [sub_8009BBC](unknown/sub-8009BBC.md)
- [sub_8009CC4](unknown/sub-8009CC4.md)
- [sub_8009D4A](unknown/sub-8009D4A.md)
- [sub_800A044](unknown/sub-800A044.md)
- [sub_800A09A](unknown/sub-800A09A.md)
- [sub_800A44E](unknown/sub-800A44E.md)
- [sub_800A622](unknown/sub-800A622.md)
- [sub_800A638](unknown/sub-800A638.md)
- [sub_8009688](unknown/sub-8009688.md)
- [sub_800A9B6](unknown/sub-800A9B6.md)
- [sub_800AA10](unknown/sub-800AA10.md)
- [sub_800AA34](unknown/sub-800AA34.md)
- [sub_800AA58](unknown/sub-800AA58.md)
- [sub_800AA7C](unknown/sub-800AA7C.md)
- [sub_800AC00](unknown/sub-800AC00.md)
- [sub_8009D94](unknown/sub-8009D94.md)
- [sub_800AB44](unknown/sub-800AB44.md)
- [sub_800A9DA](unknown/sub-800A9DA.md)
- [sub_800A49A](unknown/sub-800A49A.md)
- [sub_800A526](unknown/sub-800A526.md)
- [sub_800A572](unknown/sub-800A572.md)
- [sub_800A158](unknown/sub-800A158.md)
- [sub_800A210](unknown/sub-800A210.md)
- [sub_800A4DA](unknown/sub-800A4DA.md)
- [sub_800AC5C](unknown/sub-800AC5C.md)
- [sub_800ACAC](unknown/sub-800ACAC.md)
- [sub_800ACEA](unknown/sub-800ACEA.md)
- [sub_800AAC6](unknown/sub-800AAC6.md)
- [sub_800AE76](unknown/sub-800AE76.md)
- [sub_800AEB8](unknown/sub-800AEB8.md)
- [sub_800AEC8](unknown/sub-800AEC8.md)
- [sub_800A850](unknown/sub-800A850.md)
- [sub_800A89E](unknown/sub-800A89E.md)
- [sub_8009840](unknown/sub-8009840.md)
- [sub_800AD3E](unknown/sub-800AD3E.md)
- [sub_800A004](unknown/sub-800A004.md)
- [sub_800AEF0](unknown/sub-800AEF0.md)
- [sub_800AF44](unknown/sub-800AF44.md)
- [sub_800AFC2](unknown/sub-800AFC2.md)
- [sub_800AFD4](unknown/sub-800AFD4.md)
- [sub_800A276](unknown/sub-800A276.md)
- [sub_800A2C2](unknown/sub-800A2C2.md)
- [sub_800A346](unknown/sub-800A346.md)
- [sub_800A3A2](unknown/sub-800A3A2.md)
- [sub_8009F3C](unknown/sub-8009F3C.md)
- [sub_800A1B4](unknown/sub-800A1B4.md)
