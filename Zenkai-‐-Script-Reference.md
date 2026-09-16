Some functions may not exist across all supported games — improvements and deprecations were made between titles.
Check individual pages for game-specific notes before use.
For help reading existing scripts from the ROM and decoding them back into these function names, see [Example Scripts](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts).

## Node Types

Controls how the VM reads and executes the script stream.

- [PushByte](Zenkai/vm/dispatch-table)
- [PushVarint](Zenkai/vm/dispatch-table)
- [PushMultiVarint](Zenkai/vm/dispatch-table)
- [Step](Zenkai/vm/dispatch-table)
- [StackAnd](Zenkai/vm/dispatch-table)
- [StackNot](Zenkai/vm/dispatch-table)
- [Jump](Zenkai/vm/dispatch-table)
- [JumpIfFalse](Zenkai/vm/dispatch-table)

## Opcodes

High level game commands executed via the Step node.

### Audio

- [PlayAudio](Zenkai/opcodes/audio/play-audio)
- [PlayAudioBlocking](Zenkai/opcodes/audio/play-audio-blocking)
- [PlayAudioVolume](Zenkai/opcodes/audio/play-audio-volume)
- [PlayMusic](https://github.com/Arefu/Legacy/wiki/PlayMusic)
- [StopAllAudio](Zenkai/opcodes/audio/stop-all-audio)
- [StopAudio](Zenkai/opcodes/audio/stop-audio)
- [StopMusic](Zenkai/opcodes/audio/stop-music)

### Character

- [PushActiveCharIndex](Zenkai/opcodes/character/push-active-char-index)
- [PushActiveCharIsTransformed](Zenkai/opcodes/character/push-active-char-is-transformed)
- [PushActiveCharName](Zenkai/opcodes/character/push-active-char-name)
- [PushActiveCharNameUpper](Zenkai/opcodes/character/push-active-char-name-upper)
- [PushActiveCharHP](Zenkai/opcodes/character/push-active-char-hp)
- [PushActiveCharMaxHP](Zenkai/opcodes/character/push-active-char-max-hp)
- [PushActiveCharEP](Zenkai/opcodes/character/push-active-char-ep)
- [PushActiveCharMaxEP](Zenkai/opcodes/character/push-active-char-max-ep)
- [PushLevelUpStat1](Zenkai/opcodes/character/push-level-up-stat1)
- [PushLevelUpStat2](Zenkai/opcodes/character/push-level-up-stat2)
- [PushLevelUpStat3](Zenkai/opcodes/character/push-level-up-stat3)
- [SetActiveCharacter](Zenkai/opcodes/character/set-active-character)
- [SetActiveCharacterNoReset](Zenkai/opcodes/character/set-active-character-no-reset)
- [SetCharacterLevel](Zenkai/opcodes/character/set-character-level)
- [SetCharacterTransformation](Zenkai/opcodes/character/set-character-transformation)
- [ResetNonActiveSprites](Zenkai/opcodes/visual/reset-non-active-sprites)
- [StackGetCharLevel](Zenkai/opcodes/character/stack-get-char-level)
- [StackGetCharHP](Zenkai/opcodes/character/stack-get-char-hp)
- [StackGetCharEP](Zenkai/opcodes/character/stack-get-char-ep)
- [StackGetCharMaxHP](Zenkai/opcodes/character/stack-get-char-max-hp)
- [StackGetCharMaxEP](Zenkai/opcodes/character/stack-get-char-max-ep)
- [SetCharHP](Zenkai/opcodes/character/set-char-hp)
- [SetCharEP](Zenkai/opcodes/character/set-char-ep)
- [AddEXP](Zenkai/opcodes/character/add-exp)
- [RegisterScouterEntry](Zenkai/opcodes/quest/register-scouter-entry)

### Entity

- [CenterCameraOnChar](Zenkai/opcodes/entity/center-camera-on-char)
- [DespawnEntity](Zenkai/opcodes/entity/despawn-entity)
- [FindCharacterEntity](Zenkai/opcodes/entity/find-character-entity)
- [FindEntityByType](Zenkai/opcodes/entity/find-entity-by-type)
- [MoveEntityToPosition](Zenkai/opcodes/entity/move-entity-to-position)
- [PushEntityPosition](Zenkai/opcodes/entity/push-entity-position)
- [SetActiveEntity](Zenkai/opcodes/entity/set-active-entity)
- [SetEntityAnimation](Zenkai/opcodes/entity/set-entity-animation)
- [SetEntityFacing](Zenkai/opcodes/entity/set-entity-facing)
- [SetEntityFollow](Zenkai/opcodes/entity/set-entity-follow)
- [SetEntityPosition](Zenkai/opcodes/entity/set-entity-position)
- [SpawnItem](Zenkai/opcodes/quest/spawn-item)
- [SpawnMapEntity](Zenkai/opcodes/map/spawn-map-entity)

### Items

- [PickUpItem](Zenkai/opcodes/quest/pick-up-item)
- [RemoveItem](Zenkai/opcodes/quest/remove-item)
- [RemoveItems](Zenkai/opcodes/quest/remove-items)
- [StackGetItemCount](Zenkai/opcodes/quest/stack-get-item-count)

### Map

- [LoadMapWithEntities](Zenkai/opcodes/map/load-map-with-entities)
- [LoadMapNoEntities](Zenkai/opcodes/map/load-map-no-entities)
- [ReloadMap](Zenkai/opcodes/map/reload-map)
- [RestoreMap](Zenkai/opcodes/map/restore-map)
- [SetCollisionRect](Zenkai/opcodes/entity/set-collision-rect)
- [ClearCollisionRect](Zenkai/opcodes/entity/clear-collision-rect)
- [SetMapRestoreFlag](Zenkai/opcodes/map/set-map-restore-flag)
- [TriggerMapEvent](Zenkai/opcodes/map/trigger-map-event)
- [WarpToMapWithEntities](Zenkai/opcodes/map/warp-to-map-with-entities)
- [WarpToMapNoEntities](Zenkai/opcodes/map/warp-to-map-no-entities)

### Quest

- [SetQuestFlag](Zenkai/opcodes/quest/set-quest-flag)
- [StackTestQuestFlag](Zenkai/opcodes/quest/stack-test-quest-flag)
- [StackTestQuestFlagNot](Zenkai/opcodes/quest/stack-test-quest-flag-not)

### Stack

- [PushAccumulator](Zenkai/opcodes/stack/push-accumulator)
- [StackRand](Zenkai/opcodes/stack/stack-rand)
- [StackRandChance](Zenkai/opcodes/stack/stack-rand-chance)

### System

- [BeginCommandBatch](Zenkai/opcodes/system/begin-command-batch)
- [CommitCommandBatch](Zenkai/opcodes/system/commit-command-batch)
- [DisableWorld](Zenkai/opcodes/map/disable-world)
- [EnableWorld](Zenkai/opcodes/map/enable-world)
- [EnterSleepMode](Zenkai/opcodes/system/enter-sleep-mode)
- [PushCurrentWorld](Zenkai/opcodes/map/push-current-world)
- [PushCurrentArea](Zenkai/opcodes/map/push-current-area)
- [PushCurrentVariant](Zenkai/opcodes/map/push-current-variant)
- [ReturnToTitleScreen](Zenkai/opcodes/system/return-to-title-screen)
- [WaitFrames](Zenkai/opcodes/timing/wait-frames)

### Visual

- [DisableLayer](Zenkai/opcodes/visual/disable-layer)
- [EnableLayer](Zenkai/opcodes/visual/enable-layer)
- [FadeIn](Zenkai/opcodes/visual/fade-in)
- [FadeOut](Zenkai/opcodes/visual/fade-out)
- [FadeFromWhite](Zenkai/opcodes/visual/fade-from-white)
- [FadeToWhite](Zenkai/opcodes/visual/fade-to-white)
- [SetPlayerVisible](Zenkai/opcodes/entity/set-player-visible)
- [UploadSpritePalette](Zenkai/opcodes/visual/upload-sprite-palette)

### Deprecated

- [Deprecated_CharacterSpecialAttack](Zenkai/opcodes/character/deprecated-character-special-attack)
- [Deprecated_CharacterFollow](Zenkai/opcodes/character/deprecated-character-follow)
- [Deprecated_ShowImage](Zenkai/opcodes/visual/deprecated-show-image)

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
- [sub_800977A](Zenkai/opcodes/unknown/sub-800977-a)
- [sub_8009B94](Zenkai/opcodes/unknown/sub-8009-b94)
- [sub_8009BBC](Zenkai/opcodes/unknown/sub-8009-bbc)
- sub_8009CC4
- [sub_8009D4A](Zenkai/opcodes/unknown/sub-8009-d4-a)
- [sub_800A044](Zenkai/opcodes/unknown/sub-800-a044)
- [sub_800A09A](Zenkai/opcodes/unknown/sub-800-a09-a)
- [sub_800A44E](Zenkai/opcodes/unknown/sub-800-a44-e)
- [sub_800A622](Zenkai/opcodes/unknown/sub-800-a622)
- [sub_800A638](Zenkai/opcodes/unknown/sub-800-a638)
- [sub_8009688](Zenkai/opcodes/unknown/sub-8009688)
- sub_800A9B6
- sub_800AA10
- sub_800AA34
- sub_800AA58
- sub_800AA7C
- [sub_800AC00](Zenkai/opcodes/unknown/sub-800-ac00)
- [sub_8009D94](Zenkai/opcodes/unknown/sub-8009-d94)
- [sub_800AB44](Zenkai/opcodes/unknown/sub-800-ab44)
- sub_800A9DA
- [sub_800A49A](Zenkai/opcodes/unknown/sub-800-a49-a)
- [sub_800A526](Zenkai/opcodes/unknown/sub-800-a526)
- [sub_800A572](Zenkai/opcodes/unknown/sub-800-a572)
- [sub_800A158](Zenkai/opcodes/unknown/sub-800-a158)
- [sub_800A210](Zenkai/opcodes/unknown/sub-800-a210)
- [sub_800A4DA](Zenkai/opcodes/unknown/sub-800-a4-da)
- [sub_800AC5C](Zenkai/opcodes/unknown/sub-800-ac5-c)
- [sub_800ACAC](Zenkai/opcodes/unknown/sub-800-acac)
- [sub_800ACEA](Zenkai/opcodes/unknown/sub-800-acea)
- sub_800AAC6
- [sub_800AE76](Zenkai/opcodes/unknown/sub-800-ae76)
- sub_800AEB8
- sub_800AEC8
- [sub_800A850](Zenkai/opcodes/unknown/sub-800-a850)
- [sub_800A89E](Zenkai/opcodes/unknown/sub-800-a89-e)
- sub_8009840
- [sub_800AD3E](Zenkai/opcodes/unknown/sub-800-ad3-e)
- [sub_800A004](Zenkai/opcodes/unknown/sub-800-a004)
- [sub_800AEF0](Zenkai/opcodes/unknown/sub-800-aef0)
- [sub_800AF44](Zenkai/opcodes/unknown/sub-800-af44)
- sub_800AFC2
- [sub_800AFD4](Zenkai/opcodes/unknown/sub-800-afd4)
- [sub_800A276](Zenkai/opcodes/unknown/sub-800-a276)
- [sub_800A2C2](Zenkai/opcodes/unknown/sub-800-a2-c2)
- [sub_800A346](Zenkai/opcodes/unknown/sub-800-a346)
- [sub_800A3A2](Zenkai/opcodes/unknown/sub-800-a3-a2)
- [sub_8009F3C](Zenkai/opcodes/unknown/sub-8009-f3-c)
- [sub_800A1B4](Zenkai/opcodes/unknown/sub-800-a1-b4)
