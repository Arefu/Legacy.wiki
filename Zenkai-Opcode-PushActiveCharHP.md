# PushActiveCharHP

Pushes current HP of the active character.

## Syntax

```cpp
PushActiveCharHP()
```

## Remarks

Pushes the active character's current HP onto the VM stack.

Pushes current HP of the active character.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x0D        // Step -> BytecodeVM_PushActiveCharHP
```

## See Also

- [PushActiveCharMaxHP](Zenkai-Opcode-PushActiveCharMaxHP)
- [StackGetCharHP](Zenkai-Opcode-StackGetCharHP)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
