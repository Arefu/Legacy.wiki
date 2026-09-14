# sub_800977A

**LOW CONFIDENCE.** Pops 3 values, packs two of them into a small struct, builds a UI object via `sub_800DF1C`, then blocks with `GameLoop_ExecuteAndWait` — i.e.

## Syntax

```cpp
sub_800977A(a, b, msgOrId)
```

## Parameters

**a**  
`Integer`  
Not confirmed.

**b**  
`Integer`  
Not confirmed — packed with `a` into a 2-word struct passed to the prompt builder.

**msgOrId**  
`Integer`  
Popped last; passed as the "message" argument.

## Remarks

**LOW CONFIDENCE.** Pops 3 values, packs two of them into a small struct, builds a UI object via `sub_800DF1C`, then blocks with `GameLoop_ExecuteAndWait` — i.e. it halts script execution until the player interacts with something. Shape strongly suggests a yes/no or multi-choice menu prompt, but the vtable/update function for the resulting UI object was not traced this session, so treat this as an educated guess, not a confirmed choice-prompt API. If you need branching dialog today, verify this in-game against a known choice scene before relying on it.

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x00, N           // PushByte(a)
0x00, N           // PushByte(b)
0x00, N           // PushByte(msgOrId)
0x02, 0x1F        // Step -> sub_800977A
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
