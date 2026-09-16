# EnableDragonRadar

No arguments.

## Syntax

```cpp
EnableDragonRadar()
```

## Remarks

No arguments. Sets bit 3 (`\|= 8`) of `g_PartyState.saveExists`. The world/overview map draw routine (`sub_8017ACC`) gates per-location marker highlight logic on this exact bit — candidate "Dragon Radar / world map unlocked". Rename is a strong candidate but unverified in-game.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x72        // Step -> BytecodeVM_EnableDragonRadar
```

## See Also

- [EnableMenuAccess](Zenkai-Opcode-EnableMenuAccess)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
