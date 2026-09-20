# Variables and if/else

Zenkai now supports `var` and `if`/`else` as a readability layer on top of the
real opcode calls. This is purely a source-level convenience — the bytecode VM
itself has no local variable storage at all (confirmed via IDA: the one
candidate mechanism, `PushToAltStack`, turns out to share memory with
`LoopOrJump`'s loop-nesting counter, so it's loop bookkeeping, not a scratch
slot). Everything you write with `var`/`if` still compiles down to plain
`PushByte`/`Step`/`JumpIfFalse` bytes — the same thing the game itself expects.

## Syntax

```cpp
var count = StackGetItemCount(0);
if (count) {
    SetPlayerVisible(1);
} else {
    SetPlayerVisible(0);
}
```

`var NAME = Call(...);` only works with an opcode that actually produces a
value — anything named `Stack*` or `Push*` (e.g. `StackGetItemCount`,
`StackTestStoryFlag`, `StackRand`). Assigning from an action opcode like
`PickUpItem` is a compile error, since there's nothing to assign.

`if (cond) { ... }` and `if (cond) { ... } else { ... }` both work. `cond` is
either a `var` name or an inline call, e.g. `if (StackTestStoryFlag(5)) { ... }`.

## What actually happens when you reference a variable

Because there's no storage to hold a computed value, **every reference to a
`var` re-runs the call it's bound to.** For a pure "read game state" opcode
(a flag test, an item count, a character stat) that's completely harmless —
reading the same state twice gives the same answer. So:

```cpp
var count = StackGetItemCount(0);
SetEntityFacing(count, 1);
```

compiles to exactly what you'd expect: run `StackGetItemCount(0)`, use its
result as `SetEntityFacing`'s first argument.

**`StackRand`/`StackRandChance` are the one exception**, because they have a
real side effect (advancing the RNG) as well as a result — re-running them
gives a genuinely different value. The compiler refuses to let you reference a
`var` bound to either of them more than once:

```cpp
var r = StackRand(3);
SetEntityFacing(r, 1);
SetEntityFacing(r, 0);   // compile error: 'r' referenced twice
```

If you need the same roll used in two places, restructure around a single
branch instead (e.g. one `JumpIfFalse` on the roll, with both outcomes handled
in the two branches) rather than trying to reuse the value directly — there's
no way to make reuse safe given the VM has nowhere to cache it.

An unused `var` never runs at all (nothing references it, so nothing gets
emitted) — this is intentional, not a bug.

## What this doesn't do (yet)

- The **disassembler** (View → decode an existing script) does not reconstruct
  `var`/`if`/`else` from raw bytecode — it shows the real underlying structure
  (`t0 = Call(...);`, `JumpIfFalse(L0);`, labels) instead. Recovering
  `if`/`else` and `var` names from a flat jump/label control-flow graph is a
  much harder problem (real decompilation, not just codegen) and hasn't been
  attempted. You can freely disassemble a script written with `var`/`if`,
  re-read it in the flat form, and reassemble it — round-tripping works, the
  nicer syntax just doesn't survive the trip back.
- `for`/`while`-style loops aren't part of this yet — `LoopOrJump` (the VM's
  real decrement-and-branch primitive) still has to be authored directly.
- Only `Stack*`/`Push*`-named opcodes are eligible for `var` assignment; this is a naming-convention heuristic (matches how every opcode confirmed so far actually behaves), not something individually verified per opcode.

## See Also

- [Script Reference](Zenkai-‐-Script-Reference)
- [Jump/JumpIfFalse/LoopOrJump](Zenkai-Opcode-Jump-Family)
- [StackRand](Zenkai-Opcode-StackRand)
