# RegisterScouterEntry

Registers an entry in the in-game "Scouter" log (the series' bestiary/scan mechanic) — typically called the first time the player scouters a given enemy.

## Syntax

```cpp
RegisterScouterEntry(entryId)
```

## Parameters

**entryId**  
`Integer`  
Scouter/bestiary entry id.

## Remarks

Registers an entry in the in-game "Scouter" log (the series' bestiary/scan mechanic) — typically called the first time the player scouters a given enemy.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(entryId)
0x02, 0x8D        // Step -> BytecodeVM_RegisterScouterEntry
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
