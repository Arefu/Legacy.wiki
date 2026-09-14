# PushEntityPosition

Pushes an entity's current position onto the stack.

## Syntax

```cpp
PushEntityPosition(charIdx)
```

## Parameters

**charIdx**  
`Integer`  
Character roster index.

## Remarks

Pushes that entity's (x, y) position, as two stack values onto the VM stack.

Pushes an entity's current position onto the stack.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(charIdx)
0x02, 0x8F        // Step -> BytecodeVM_PushEntityPosition
```

## See Also

- [SetEntityPosition](../entity/set-entity-position.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
