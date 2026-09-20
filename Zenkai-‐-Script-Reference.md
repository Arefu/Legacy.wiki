Some functions may not exist across all supported games — improvements and deprecations were made between titles.
Check individual pages for game-specific notes before use.
For help reading existing scripts from the ROM and decoding them back into these function names, see [Example Scripts](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts).

For a readability layer on top of raw opcode calls -- `var NAME = Call(...);` and `if (cond) { ... } else { ... }`, both compiling down to the exact same bytecode the game expects -- see [Variables and if/else](Zenkai-Vars-And-If).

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
- [FlyToPosition](Zenkai-Opcode-FlyToPosition)
- [PushEntityPosition](Zenkai-Opcode-PushEntityPosition)
- [SetActiveEntity](Zenkai-Opcode-SetActiveEntity)
- [SetEntityAnimation](Zenkai-Opcode-SetEntityAnimation)
- [SetEntityFacing](Zenkai-Opcode-SetEntityFacing)
- [SetEntityFollow](Zenkai-Opcode-SetEntityFollow)
- [SetEntityPosition](Zenkai-Opcode-SetEntityPosition)
- [SpawnItem](Zenkai-Opcode-SpawnItem)
- [SpawnMapEntity](Zenkai-Opcode-SpawnMapEntity)
- [WalkToPosition](Zenkai-Opcode-WalkToPosition)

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

- [SetStoryFlag](Zenkai-Opcode-SetStoryFlag)
- [ClearStoryFlag](Zenkai-Opcode-ClearStoryFlag)
- [StackTestStoryFlag](Zenkai-Opcode-StackTestStoryFlag)
- [StackTestStoryFlagNot](Zenkai-Opcode-StackTestStoryFlagNot)
- [SetPartyMemberFlag](Zenkai-Opcode-SetPartyMemberFlag) — NOT the quest log; see its page
- [StackTestPartyMemberFlag](Zenkai-Opcode-StackTestPartyMemberFlag)
- [PanCameraToPosition](Zenkai-Opcode-PanCameraToPosition)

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
- [DrawBossHealthBar](Zenkai-Opcode-DrawBossHealthBar)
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
- [WhiteFadeOut](Zenkai-Opcode-WhiteFadeOut)
- [WhiteFlash](Zenkai-Opcode-WhiteFlash)
- sub_8009CC4
- [EntityWaitFrames](Zenkai-Opcode-EntityWaitFrames)
- [EntityWaitTouchPlayer](Zenkai-Opcode-EntityWaitTouchPlayer)
- [SetEntityPositionInstant](Zenkai-Opcode-SetEntityPositionInstant)
- [WaitForConfirmButton](Zenkai-Opcode-WaitForConfirmButton)
- [WaitFramesSimple](Zenkai-Opcode-WaitFramesSimple)
- [SetBgLayerPriority](Zenkai-Opcode-SetBgLayerPriority)
- sub_800A9B6
- sub_800AA10
- sub_800AA34
- sub_800AA58
- sub_800AA7C
- [FindPlayerEntity](Zenkai-Opcode-FindPlayerEntity)
- [WalkByOffset](Zenkai-Opcode-WalkByOffset)
- [DrawBossHealthBarRange](Zenkai-Opcode-DrawBossHealthBarRange)
- sub_800A9DA
- [EntityStopMovement](Zenkai-Opcode-EntityStopMovement)
- [EntitySetVelocity](Zenkai-Opcode-EntitySetVelocity)
- [PlayDamageEffect](Zenkai-Opcode-PlayDamageEffect)
- [NPCFireKiBlastAtEntity](Zenkai-Opcode-NPCFireKiBlastAtEntity)
- [NPCFireKiBlast](Zenkai-Opcode-NPCFireKiBlast)
- [SpawnDustCloud](Zenkai-Opcode-SpawnDustCloud)
- [sub_800AC5C](Zenkai-Opcode-sub_800AC5C)
- [sub_800ACAC](Zenkai-Opcode-sub_800ACAC)
- [sub_800ACEA](Zenkai-Opcode-sub_800ACEA)
- sub_800AAC6
- [PlaySFX](Zenkai-Opcode-PlaySFX)
- sub_800AEB8
- sub_800AEC8
- [RemoveRectFromMask2](Zenkai-Opcode-RemoveRectFromMask2)
- [AddRectToMask2](Zenkai-Opcode-AddRectToMask2)
- sub_8009840
- [sub_800AD3E](Zenkai-Opcode-sub_800AD3E)
- [SetEntityAnimationNoWait](Zenkai-Opcode-SetEntityAnimationNoWait)
- [DrawSprite](Zenkai-Opcode-DrawSprite)
- [PlayCredits](Zenkai-Opcode-PlayCredits)
- sub_800AFC2
- [sub_800AFD4](Zenkai-Opcode-sub_800AFD4)
- [ScreenShake](Zenkai-Opcode-ScreenShake)
- [FlashScreenColor](Zenkai-Opcode-FlashScreenColor)
- [GlideToPosition](Zenkai-Opcode-GlideToPosition)
- [NPCFireKamehameha](Zenkai-Opcode-NPCFireKamehameha)
- [LockEntityPose](Zenkai-Opcode-LockEntityPose)
- [NPCFireBigBangAtEntity](Zenkai-Opcode-NPCFireBigBangAtEntity)
