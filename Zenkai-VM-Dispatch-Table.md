# Main Dispatch Table

This is `BytecodeVM_MainDispatchTable` at ROM address `0x83B5C00` (30 entries, opcodes `0x00`-`0x1D`).
The VM's execution loop (`BytecodeVM_ExecuteScript`, `0x80092E4`) reads one byte at a time from the
script stream and indexes this table — **not** the [Opcode Table](Zenkai-VM-Opcode-Table), which is only
reached indirectly via the `Step` node (`0x02`) below. See
[How to Read Scripts](Zenkai-Example-Scripts) for the byte-level walkthrough these two tables
work together to produce.

| Op | Name | Operand | Notes |
|---|---|---|---|
| 0x00 | PushByte | 1 byte, unsigned | Pushes a literal byte. |
| 0x01 | PushVarint | LEB128 + zigzag | Pushes a single multi-byte signed integer. |
| 0x02 | Step | 1 byte → [Opcode Table](Zenkai-VM-Opcode-Table) | Invokes one of the 145 game-action opcodes. |
| 0x03 | (type handler dispatch) | 1 byte → type handler table (`0x83B5F70`) | Pops the value/target off the VM stack; used for l-value access (get/set a "variable" — local slot, global, or quest flag). |
| 0x04 | StackAnd | none | Pops 2, pushes logical AND. |
| 0x05 | StackNot | none | Pops 1, pushes logical NOT. |
| 0x06 | StackNegate | none | Pops 1, pushes arithmetic negation. |
| 0x07 | StackAdd | none | Pops 2, pushes sum. |
| 0x08 | StackSub | none | Pops 2, pushes difference. |
| 0x09 | StackMul | none | Pops 2, pushes product. |
| 0x0A | StackDiv | none | Pops 2, pushes quotient. |
| 0x0B | StackCmpEq | none | Pops 2, pushes `a == b`. |
| 0x0C | StackCmpNe | none | Pops 2, pushes `a != b`. |
| 0x0D | StackCmpGt | none | Pops 2, pushes `a > b`. |
| 0x0E | StackCmpGe | none | Pops 2, pushes `a >= b`. |
| 0x0F | StackCmpLt | none | Pops 2, pushes `a < b`. |
| 0x10 | StackCmpLe | none | Pops 2, pushes `a <= b`. |
| 0x11 | END | — | The **only** valid script terminator — a `NULL` slot in this table. Any other value here would crash; do not emit an opcode `0x1E` or higher expecting it to also terminate (see [Jump / JumpIfFalse / LoopOrJump](Zenkai-Opcode-Jump-Family) for a historical bug this caused in the C# tooling). |
| 0x12 | Jump | 1 **signed** byte, relative | See [Jump / JumpIfFalse / LoopOrJump](Zenkai-Opcode-Jump-Family). |
| 0x13 | JumpIfFalse | 1 **signed** byte, relative | Pops the condition. See link above. |
| 0x14 | StackPop | none | Discards the top of stack. |
| 0x15 | StepTypePost_Pop | 1 byte, reused as the index into **both** Opcode Table and type handler table | Post-op variable access variant. |
| 0x16 | StepTypePost_IncPeek | 1 byte, reused as the index into **both** Opcode Table and type handler table | |
| 0x17 | StepTypePost_Peek | 1 byte, reused as the index into **both** Opcode Table and type handler table | |
| 0x18 | StepTypePost_PopDec | 1 byte, reused as the index into **both** Opcode Table and type handler table | |
| 0x19 | StepTypePost_DecPeek | 1 byte, reused as the index into **both** Opcode Table and type handler table | |
| 0x1A | StepTypePost_PeekDec | 1 byte, reused as the index into **both** Opcode Table and type handler table | |
| 0x1B | PushToAltStack | none | Pops 1, moves it to a secondary stack. |
| 0x1C | LoopOrJump | 1 **signed** byte | Not a plain jump — see [Jump / JumpIfFalse / LoopOrJump](Zenkai-Opcode-Jump-Family). |
| 0x1D | PushMultiVarint | 1 count byte + N × (LEB128 + zigzag) | Pushes N values in one node — see the `PushMultiVarint(5)` examples in [Zenkai Example Scripts](Zenkai-Example-Scripts). |

> [!NOTE]
> `0x15`–`0x1A` (`StepTypePost_*`) read a single operand byte and reuse it as the index into
> both the Opcode Table and the type handler table. An earlier revision of this page described
> two separate operand bytes; that was incorrect and had propagated into the C# tooling's
> disassemblers, where it desynchronized every instruction following a `StepTypePost_*` op.
> This table reflects the layout confirmed by decompiling each handler.

## See Also

- [Opcode Table](Zenkai-VM-Opcode-Table) — the 145 game-action opcodes reached via `Step` (`0x02`).
- [Jump / JumpIfFalse / LoopOrJump](Zenkai-Opcode-Jump-Family)
- [Zenkai Example Scripts](Zenkai-Example-Scripts)

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
