# SetPlayerVisible

Shows or hides the player's sprite without despawning the entity (e.g.

## Syntax

```cpp
SetPlayerVisible(visible)
```

## Parameters

**visible**  
`Integer`  
Boolean-ish value.

## Remarks

Shows or hides the player's sprite without despawning the entity (e.g. for cutscenes where the player "disappears").

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(visible)
0x02, 0x56        // Step -> BytecodeVM_SetPlayerVisible
```

## See Also

- [DespawnCharacterAndRecordPosition](../entity/despawn-character-and-record-position.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
