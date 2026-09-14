# CenterCameraOnChar

Pops a character index and centers the camera on that character's entity.

## Syntax

```cpp
CenterCameraOnChar(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Pops a character index and centers the camera on that character's entity.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x20        // Step -> BytecodeVM_CenterCameraOnChar
```

## See Also

- [SetActiveEntity](../entity/set-active-entity.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
