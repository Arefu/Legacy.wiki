# EnableMenuAccess

No arguments.

## Syntax

```cpp
EnableMenuAccess()
```

## Remarks

No arguments. Sets bit 2 (`\|= 4`) of `g_PartyState.saveExists`. The overworld input handler (`sub_8004CAC`) gates the SELECT/START pause-menu shortcuts on this exact bit — likely used once at the end of the intro to let the player open the pause menu for the first time. Rename is a strong candidate but unverified in-game.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x71        // Step -> BytecodeVM_EnableMenuAccess
```

## See Also

- [EnableDragonRadar](Zenkai-Opcode-EnableDragonRadar)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
