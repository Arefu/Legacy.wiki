Some functions may not exist across all supported games — improvements and deprecations were made between titles.
Check individual pages for game-specific notes before use.
For help reading existing scripts from the ROM and decoding them back into these function names, see [Example Scripts](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts).

## Node Types

Controls how the VM reads and executes the script stream.

- [PushByte](Zenkai-VM-Dispatch-Table)
- [PushVarint](Zenkai-VM-Dispatch-Table)
- [PushMultiVarint](Zenkai-VM-Dispatch-Table)
- [Step](Zenkai-VM-Dispatch-Table)
- [StackAnd](Zenkai-VM-Dispatch-Table)
- [StackNot](Zenkai-VM-Dispatch-Table)
- [Jump](Zenkai-VM-Dispatch-Table)
- [JumpIfFalse](Zenkai-VM-Dispatch-Table)

## Opcodes

High level game commands executed via the Step node.

### Audio

- [PlayAudio](Zenkai-Opcode-PlayAudio)
- [PlayAudioBlocking](Zenkai-Opcode-PlayAudioBlocking)
- [PlayAudioVolume](Zenkai-Opcode-PlayAudioVolume)
- [PlayMusic](https://github.com/Arefu/Legacy/wiki/Zenkai-Opcode-PlayMusic)
- [StopAllAudio](Zenkai-Opcode-StopAllAudio)
- [StopAudio](Zenkai-Opcode-StopAudio)
- [StopMusic](Zenkai-Opcode-StopMusic)

### Character

- [PushActiveCharIndex](Zenkai-Opcode-PushActiveCharIndex)
- [PushActiveCharIsTransformed](Zenkai-Opcode-PushActiveCharIsTransformed)
- [PushActiveCharName](Zenkai-Opcode-PushActiveCharName)
- [PushActiveCharNameUpper](Zenkai-Opcode-PushActiveCharNameUpper)
- [PushActiveCharHP](Zenkai-Opcode-PushActiveCharHP)
- [PushActiveCharMaxHP](Zenkai-Opcode-PushActiveCharMaxHP)
- [PushActiveCharEP](Zenkai-Opcode-PushActiveCharEP)
- [PushActiveCharMaxEP](Zenkai-Opcode-PushActiveCharMaxEP)
- [PushLevelUpStat1](Zenkai-Opcode-PushLevelUpStat1)
- [PushLevelUpStat2](Zenkai-Opcode-PushLevelUpStat2)
- [PushLevelUpStat3](Zenkai-Opcode-PushLevelUpStat3)
- [SetActiveCharacter](Zenkai-Opcode-SetActiveCharacter)
- [SetActiveCharacterNoReset](Zenkai-Opcode-SetActiveCharacterNoReset)
- [SetCharacterLevel](Zenkai-Opcode-SetCharacterLevel)
- [SetCharacterTransformation](Zenkai-Opcode-SetCharacterTransformation)
- [ResetNonActiveSprites](Zenkai-Opcode-ResetNonActiveSprites)
- [StackGetCharLevel](Zenkai-Opcode-StackGetCharLevel)
- [StackGetCharHP](Zenkai-Opcode-StackGetCharHP)
- [StackGetCharEP](Zenkai-Opcode-StackGetCharEP)
- [StackGetCharMaxHP](Zenkai-Opcode-StackGetCharMaxHP)
- [StackGetCharMaxEP](Zenkai-Opcode-StackGetCharMaxEP)
- [SetCharHP](Zenkai-Opcode-SetCharHP)
- [SetCharEP](Zenkai-Opcode-SetCharEP)
- [AddEXP](Zenkai-Opcode-AddEXP)
- [RegisterScouterEntry](Zenkai-Opcode-RegisterScouterEntry)

### Entity

- [CenterCameraOnChar](Zenkai-Opcode-CenterCameraOnChar)
- [DespawnEntity](Zenkai-Opcode-DespawnEntity)
- [FindCharacterEntity](Zenkai-Opcode-FindCharacterEntity)
- [FindEntityByType](Zenkai-Opcode-FindEntityByType)
- [MoveEntityToPosition](Zenkai-Opcode-MoveEntityToPosition)
- [PushEntityPosition](Zenkai-Opcode-PushEntityPosition)
- [SetActiveEntity](Zenkai-Opcode-SetActiveEntity)
- [SetEntityAnimation](Zenkai-Opcode-SetEntityAnimation)
- [SetEntityFacing](Zenkai-Opcode-SetEntityFacing)
- [SetEntityFollow](Zenkai-Opcode-SetEntityFollow)
- [SetEntityPosition](Zenkai-Opcode-SetEntityPosition)
- [SpawnItem](Zenkai-Opcode-SpawnItem)
- [SpawnMapEntity](Zenkai-Opcode-SpawnMapEntity)

### Items

- [PickUpItem](Zenkai-Opcode-PickUpItem)
- [RemoveItem](Zenkai-Opcode-RemoveItem)
- [RemoveItems](Zenkai-Opcode-RemoveItems)
- [StackGetItemCount](Zenkai-Opcode-StackGetItemCount)

### Map

- [LoadMapWithEntities](Zenkai-Opcode-LoadMapWithEntities)
- [LoadMapNoEntities](Zenkai-Opcode-LoadMapNoEntities)
- [ReloadMap](Zenkai-Opcode-ReloadMap)
- [RestoreMap](Zenkai-Opcode-RestoreMap)
- [SetCollisionRect](Zenkai-Opcode-SetCollisionRect)
- [ClearCollisionRect](Zenkai-Opcode-ClearCollisionRect)
- [SetMapRestoreFlag](Zenkai-Opcode-SetMapRestoreFlag)
- [TriggerMapEvent](Zenkai-Opcode-TriggerMapEvent)
- [WarpToMapWithEntities](Zenkai-Opcode-WarpToMapWithEntities)
- [WarpToMapNoEntities](Zenkai-Opcode-WarpToMapNoEntities)

### Quest

- [SetQuestFlag](Zenkai-Opcode-SetQuestFlag)
- [StackTestQuestFlag](Zenkai-Opcode-StackTestQuestFlag)
- [StackTestQuestFlagNot](Zenkai-Opcode-StackTestQuestFlagNot)

### Stack

- [PushAccumulator](Zenkai-Opcode-PushAccumulator)
- [StackRand](Zenkai-Opcode-StackRand)
- [StackRandChance](Zenkai-Opcode-StackRandChance)

### System

- [BeginCommandBatch](Zenkai-Opcode-BeginCommandBatch)
- [CommitCommandBatch](Zenkai-Opcode-CommitCommandBatch)
- [DisableWorld](Zenkai-Opcode-DisableWorld)
- [EnableWorld](Zenkai-Opcode-EnableWorld)
- [EnterSleepMode](Zenkai-Opcode-EnterSleepMode)
- [PushCurrentWorld](Zenkai-Opcode-PushCurrentWorld)
- [PushCurrentArea](Zenkai-Opcode-PushCurrentArea)
- [PushCurrentVariant](Zenkai-Opcode-PushCurrentVariant)
- [ReturnToTitleScreen](Zenkai-Opcode-ReturnToTitleScreen)
- [WaitFrames](Zenkai-Opcode-WaitFrames)

### Visual

- [DisableLayer](Zenkai-Opcode-DisableLayer)
- [EnableLayer](Zenkai-Opcode-EnableLayer)
- [FadeIn](Zenkai-Opcode-FadeIn)
- [FadeOut](Zenkai-Opcode-FadeOut)
- [FadeFromWhite](Zenkai-Opcode-FadeFromWhite)
- [FadeToWhite](Zenkai-Opcode-FadeToWhite)
- [SetPlayerVisible](Zenkai-Opcode-SetPlayerVisible)
- [UploadSpritePalette](Zenkai-Opcode-UploadSpritePalette)

### Deprecated

- [Deprecated_CharacterSpecialAttack](Zenkai-Opcode-Deprecated_CharacterSpecialAttack)
- [Deprecated_CharacterFollow](Zenkai-Opcode-Deprecated_CharacterFollow)
- [Deprecated_ShowImage](Zenkai-Opcode-Deprecated_ShowImage)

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
- [sub_800977A](Zenkai-Opcode-sub_800977A)
- [sub_8009B94](Zenkai-Opcode-sub_8009B94)
- [sub_8009BBC](Zenkai-Opcode-sub_8009BBC)
- sub_8009CC4
- [sub_8009D4A](Zenkai-Opcode-sub_8009D4A)
- [sub_800A044](Zenkai-Opcode-sub_800A044)
- [sub_800A09A](Zenkai-Opcode-sub_800A09A)
- [sub_800A44E](Zenkai-Opcode-sub_800A44E)
- [sub_800A622](Zenkai-Opcode-sub_800A622)
- [sub_800A638](Zenkai-Opcode-sub_800A638)
- [sub_8009688](Zenkai-Opcode-sub_8009688)
- sub_800A9B6
- sub_800AA10
- sub_800AA34
- sub_800AA58
- sub_800AA7C
- [sub_800AC00](Zenkai-Opcode-sub_800AC00)
- [sub_8009D94](Zenkai-Opcode-sub_8009D94)
- [sub_800AB44](Zenkai-Opcode-sub_800AB44)
- sub_800A9DA
- [sub_800A49A](Zenkai-Opcode-sub_800A49A)
- [sub_800A526](Zenkai-Opcode-sub_800A526)
- [sub_800A572](Zenkai-Opcode-sub_800A572)
- [sub_800A158](Zenkai-Opcode-sub_800A158)
- [sub_800A210](Zenkai-Opcode-sub_800A210)
- [sub_800A4DA](Zenkai-Opcode-sub_800A4DA)
- [sub_800AC5C](Zenkai-Opcode-sub_800AC5C)
- [sub_800ACAC](Zenkai-Opcode-sub_800ACAC)
- [sub_800ACEA](Zenkai-Opcode-sub_800ACEA)
- sub_800AAC6
- [sub_800AE76](Zenkai-Opcode-sub_800AE76)
- sub_800AEB8
- sub_800AEC8
- [sub_800A850](Zenkai-Opcode-sub_800A850)
- [sub_800A89E](Zenkai-Opcode-sub_800A89E)
- sub_8009840
- [sub_800AD3E](Zenkai-Opcode-sub_800AD3E)
- [sub_800A004](Zenkai-Opcode-sub_800A004)
- [sub_800AEF0](Zenkai-Opcode-sub_800AEF0)
- [sub_800AF44](Zenkai-Opcode-sub_800AF44)
- sub_800AFC2
- [sub_800AFD4](Zenkai-Opcode-sub_800AFD4)
- [sub_800A276](Zenkai-Opcode-sub_800A276)
- [sub_800A2C2](Zenkai-Opcode-sub_800A2C2)
- [sub_800A346](Zenkai-Opcode-sub_800A346)
- [sub_800A3A2](Zenkai-Opcode-sub_800A3A2)
- [sub_8009F3C](Zenkai-Opcode-sub_8009F3C)
- [sub_800A1B4](Zenkai-Opcode-sub_800A1B4)
