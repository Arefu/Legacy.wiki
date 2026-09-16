Some functions may not exist across all supported games — improvements and deprecations were made between titles.
Check individual pages for game-specific notes before use.
For help reading existing scripts from the ROM and decoding them back into these function names, see [Example Scripts](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts).

## Node Types

Controls how the VM reads and executes the script stream.

- [PushByte](dispatch-table)
- [PushVarint](dispatch-table)
- [PushMultiVarint](dispatch-table)
- [Step](dispatch-table)
- [StackAnd](dispatch-table)
- [StackNot](dispatch-table)
- [Jump](dispatch-table)
- [JumpIfFalse](dispatch-table)

## Opcodes

High level game commands executed via the Step node.

### Audio

- [PlayAudio](play-audio)
- [PlayAudioBlocking](play-audio-blocking)
- [PlayAudioVolume](play-audio-volume)
- [PlayMusic](https://github.com/Arefu/Legacy/wiki/PlayMusic)
- [StopAllAudio](stop-all-audio)
- [StopAudio](stop-audio)
- [StopMusic](stop-music)

### Character

- [PushActiveCharIndex](push-active-char-index)
- [PushActiveCharIsTransformed](push-active-char-is-transformed)
- [PushActiveCharName](push-active-char-name)
- [PushActiveCharNameUpper](push-active-char-name-upper)
- [PushActiveCharHP](push-active-char-hp)
- [PushActiveCharMaxHP](push-active-char-max-hp)
- [PushActiveCharEP](push-active-char-ep)
- [PushActiveCharMaxEP](push-active-char-max-ep)
- [PushLevelUpStat1](push-level-up-stat1)
- [PushLevelUpStat2](push-level-up-stat2)
- [PushLevelUpStat3](push-level-up-stat3)
- [SetActiveCharacter](set-active-character)
- [SetActiveCharacterNoReset](set-active-character-no-reset)
- [SetCharacterLevel](set-character-level)
- [SetCharacterTransformation](set-character-transformation)
- [ResetNonActiveSprites](reset-non-active-sprites)
- [StackGetCharLevel](stack-get-char-level)
- [StackGetCharHP](stack-get-char-hp)
- [StackGetCharEP](stack-get-char-ep)
- [StackGetCharMaxHP](stack-get-char-max-hp)
- [StackGetCharMaxEP](stack-get-char-max-ep)
- [SetCharHP](set-char-hp)
- [SetCharEP](set-char-ep)
- [AddEXP](add-exp)
- [RegisterScouterEntry](register-scouter-entry)

### Entity

- [CenterCameraOnChar](center-camera-on-char)
- [DespawnEntity](despawn-entity)
- [FindCharacterEntity](find-character-entity)
- [FindEntityByType](find-entity-by-type)
- [MoveEntityToPosition](move-entity-to-position)
- [PushEntityPosition](push-entity-position)
- [SetActiveEntity](set-active-entity)
- [SetEntityAnimation](set-entity-animation)
- [SetEntityFacing](set-entity-facing)
- [SetEntityFollow](set-entity-follow)
- [SetEntityPosition](set-entity-position)
- [SpawnItem](spawn-item)
- [SpawnMapEntity](spawn-map-entity)

### Items

- [PickUpItem](pick-up-item)
- [RemoveItem](remove-item)
- [RemoveItems](remove-items)
- [StackGetItemCount](stack-get-item-count)

### Map

- [LoadMapWithEntities](load-map-with-entities)
- [LoadMapNoEntities](load-map-no-entities)
- [ReloadMap](reload-map)
- [RestoreMap](restore-map)
- [SetCollisionRect](set-collision-rect)
- [ClearCollisionRect](clear-collision-rect)
- [SetMapRestoreFlag](set-map-restore-flag)
- [TriggerMapEvent](trigger-map-event)
- [WarpToMapWithEntities](warp-to-map-with-entities)
- [WarpToMapNoEntities](warp-to-map-no-entities)

### Quest

- [SetQuestFlag](set-quest-flag)
- [StackTestQuestFlag](stack-test-quest-flag)
- [StackTestQuestFlagNot](stack-test-quest-flag-not)

### Stack

- [PushAccumulator](push-accumulator)
- [StackRand](stack-rand)
- [StackRandChance](stack-rand-chance)

### System

- [BeginCommandBatch](begin-command-batch)
- [CommitCommandBatch](commit-command-batch)
- [DisableWorld](disable-world)
- [EnableWorld](enable-world)
- [EnterSleepMode](enter-sleep-mode)
- [PushCurrentWorld](push-current-world)
- [PushCurrentArea](push-current-area)
- [PushCurrentVariant](push-current-variant)
- [ReturnToTitleScreen](return-to-title-screen)
- [WaitFrames](wait-frames)

### Visual

- [DisableLayer](disable-layer)
- [EnableLayer](enable-layer)
- [FadeIn](fade-in)
- [FadeOut](fade-out)
- [FadeFromWhite](fade-from-white)
- [FadeToWhite](fade-to-white)
- [SetPlayerVisible](set-player-visible)
- [UploadSpritePalette](upload-sprite-palette)

### Deprecated

- [Deprecated_CharacterSpecialAttack](deprecated-character-special-attack)
- [Deprecated_CharacterFollow](deprecated-character-follow)
- [Deprecated_ShowImage](deprecated-show-image)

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
- [sub_800977A](sub-800977-a)
- [sub_8009B94](sub-8009-b94)
- [sub_8009BBC](sub-8009-bbc)
- sub_8009CC4
- [sub_8009D4A](sub-8009-d4-a)
- [sub_800A044](sub-800-a044)
- [sub_800A09A](sub-800-a09-a)
- [sub_800A44E](sub-800-a44-e)
- [sub_800A622](sub-800-a622)
- [sub_800A638](sub-800-a638)
- [sub_8009688](sub-8009688)
- sub_800A9B6
- sub_800AA10
- sub_800AA34
- sub_800AA58
- sub_800AA7C
- [sub_800AC00](sub-800-ac00)
- [sub_8009D94](sub-8009-d94)
- [sub_800AB44](sub-800-ab44)
- sub_800A9DA
- [sub_800A49A](sub-800-a49-a)
- [sub_800A526](sub-800-a526)
- [sub_800A572](sub-800-a572)
- [sub_800A158](sub-800-a158)
- [sub_800A210](sub-800-a210)
- [sub_800A4DA](sub-800-a4-da)
- [sub_800AC5C](sub-800-ac5-c)
- [sub_800ACAC](sub-800-acac)
- [sub_800ACEA](sub-800-acea)
- sub_800AAC6
- [sub_800AE76](sub-800-ae76)
- sub_800AEB8
- sub_800AEC8
- [sub_800A850](sub-800-a850)
- [sub_800A89E](sub-800-a89-e)
- sub_8009840
- [sub_800AD3E](sub-800-ad3-e)
- [sub_800A004](sub-800-a004)
- [sub_800AEF0](sub-800-aef0)
- [sub_800AF44](sub-800-af44)
- sub_800AFC2
- [sub_800AFD4](sub-800-afd4)
- [sub_800A276](sub-800-a276)
- [sub_800A2C2](sub-800-a2-c2)
- [sub_800A346](sub-800-a346)
- [sub_800A3A2](sub-800-a3-a2)
- [sub_8009F3C](sub-8009-f3-c)
- [sub_800A1B4](sub-800-a1-b4)
