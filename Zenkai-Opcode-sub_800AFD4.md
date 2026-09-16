# sub_800AFD4

**LOW CONFIDENCE.** No arguments.

## Syntax

```cpp
sub_800AFD4()
```

## Remarks

**LOW CONFIDENCE.** No arguments. Spawns an entity via `sub_801C4B0` and adds it to the entity list. Purpose unknown — no arguments at all makes this likely a fixed, singleton entity (e.g. a persistent UI overlay or effect).

## Examples

Minimal illustrative encoding (synthetic, not from a real ROM script):

```cpp
0x02, 0x82        // Step -> sub_800AFD4
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
