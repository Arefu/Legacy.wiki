# TriggerMapEvent

Fires a named map event by id — the general-purpose "trigger something the map itself defines" hook, separate from dialog-embedded scripts.

## Syntax

```cpp
TriggerMapEvent(eventId)
```

## Parameters

**eventId**  
`Integer`  
Map event id.

## Remarks

Fires a named map event by id — the general-purpose "trigger something the map itself defines" hook, separate from dialog-embedded scripts.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(eventId)
0x02, 0x54        // Step -> BytecodeVM_TriggerMapEvent
```

## See Also

- [SpawnMapEntity](Zenkai-Opcode-SpawnMapEntity)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
