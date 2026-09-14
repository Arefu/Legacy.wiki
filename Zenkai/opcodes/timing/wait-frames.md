# WaitFrames

Pops a frame count and pauses script execution for that many frames.

## Syntax

```cpp
WaitFrames(frames)
```

## Parameters

**frames**  
`Integer`  
Number of frames to wait.

## Remarks

Pops a frame count and pauses script execution for that many frames. Real ROM usage: the Intro Sequence waits 180 frames before fading out — see the worked example below.

## Examples

From [Intro Sequence Script #1](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts#intro-sequence-script-1):

**ROM Address:** `0x083B827B`

```cpp
0x00, 0xB4        // PushByte(180)
0x02, 0x45        // Step -> WaitFrames
```

## Applies To

| Game             | Notes     |
| ---------------- | --------- |
| Legacy of Goku 2 | Supported |
