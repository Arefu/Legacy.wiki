# Jump / JumpIfFalse / LoopOrJump

These are three **main dispatch table** nodes (`0x12`, `0x13`, `0x1C`), not `Step`-table opcodes —
they control the script's instruction pointer directly rather than performing a game action. All
three take the **same operand shape**: one signed byte, relative to the address immediately after
the operand. This page exists because an earlier pass of the C# decoder tooling in this repo
(`DBZKit/Legacy/SView_Decode.cs`) decoded all three as LEB128 varints instead, which silently
desynced every following instruction in any script that used them — confirmed and fixed via IDA
disassembly; see `DBZKit/BytecodeVM_OpCodes.md` for the fix history.

## Syntax

```cpp
Jump(offset)
JumpIfFalse(offset)
LoopOrJump(offset)
```

## Parameters

**offset**  
`SByte` (signed 8-bit, `-128`..`127`)  
Relative branch distance. The base for the jump is the address of the byte **after** this operand
— not the start of the Jump node itself.

## Remarks

**Jump** (`0x12`, `BytecodeVM_Jump` at `0x80090FE`) unconditionally sets
`pc = pc_after_operand + offset`.

**JumpIfFalse** (`0x13`, `BytecodeVM_JumpIfFalse` at `0x800910A`) pops the top of the VM stack; if
it's falsy, branches the same way Jump does. If truthy, execution simply continues to the next
instruction.

**LoopOrJump** (`0x1C`, `BytecodeVM_LoopOrJump` at `0x800926C`) is **not a plain jump** — it's a
decrement-and-branch (closer to a `dbnz` than a `jmp`). It decrements a per-nesting-depth loop
counter stored in the VM context (`ctx+0x44`, an array indexed by loop nesting depth). While the
counter hasn't reached `1`, it branches **backward** by `offset` (`pc -= offset`); on the final
iteration it falls through with no branch at all, letting the loop end naturally. Because of this,
`offset` for `LoopOrJump` should be written as a **positive** distance back to the top of the loop
body — the VM negates it internally, it does not use the same sign convention you'd read off a
disassembly listing of `Jump`.

None of these three pop/push anything themselves except `JumpIfFalse`'s condition — they exist
purely to redirect the VM's own instruction pointer within a single script's bytecode stream. This
is a different mechanism from a [dialog entry](../../opcodes) chaining to a different entry via its
`Index` field (see `DBZKit/Dialog_Format.md`) — that's a much coarser jump between entire dialog
lines, not a branch inside one script.

## Examples

Skip the next instruction if a quest flag is not set (`JumpIfFalse`), otherwise fall through and
play a sound:

```cpp
0x00, 0x05        // PushByte(5)             -- quest flag id
0x02, 0x13        // Step -> StackTestQuestFlag
0x13, 0x04        // JumpIfFalse +4           -- skip the next 4 bytes if flag not set
0x00, 0x07        // PushByte(7)              -- sound id
0x02, 0x2E        // Step -> PlayAudio
0x11              // END
```

A loop that runs 3 times (conceptual — exact counter-initialization opcode not covered in this
pass; shown to illustrate the branch direction only):

```cpp
// ... loop body ...
0x1C, 0x08        // LoopOrJump 8   -- branches BACK 8 bytes while the loop counter hasn't hit 1
```

## See Also

- [Main Dispatch Table](../../vm/dispatch-table.md)
- [Opcode Table](../../vm/opcode-table.md)
- [StackTestQuestFlag](../quest/stack-test-quest-flag.md)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
