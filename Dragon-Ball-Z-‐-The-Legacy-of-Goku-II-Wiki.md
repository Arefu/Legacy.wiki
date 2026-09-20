<div align="center">

<img src="https://github.com/Arefu/Legacy/raw/master/Assets/Covers/DBZLOG2.png" alt="Dragon Ball Z: The Legacy of Goku II" width="240">

# 🐉 Dragon Ball Z: The Legacy of Goku II
## Modding & Reverse-Engineering Wiki

*"That's quite a move. I must find out how he does that."*

![Game code](https://img.shields.io/badge/game%20code-ALFE-orange?style=flat-square)
![Platform](https://img.shields.io/badge/platform-Game%20Boy%20Advance-blue?style=flat-square)
![Tools](https://img.shields.io/badge/tools-.NET%2010%20%C2%B7%20Windows-512bd4?style=flat-square)
![Research](https://img.shields.io/badge/research-IDA%20Pro%209.3-red?style=flat-square)

**Sprites. Dialogue. Cutscene scripts. Music. Maps. Quests. Party & abilities.**
The game compresses everything and documents nothing. This wiki fixes the second part.

</div>

---

## ⚡ What can you actually do?

Short answer: a lot more than anyone expected. Every row below is backed by working code in this repo, plus notes on how it works underneath.

| | What's possible | Where |
|---|---|---|
| 🎨 **Sprites & animation** | Dump all 150 character sprites to PNG (plus the raw tile `.bin`), recolour them, import them back. Clone a sprite into a brand-new sprite ID. Point an ability at a different animation slot. | DBZKit → Sprite editor |
| 💬 **Dialogue** | Rewrite conversations: plain lines, a speaker/portrait per line, and `#script:` steps that fire game events in the middle of a chat (like Yajirobe's Senzu Bean gift). Covers town NPCs, enemy dialogue, triggers, items and objects. | Legacy · Dragon Radar |
| ⚙️ **Events & cutscenes** | Write scripts for the game's own bytecode VM in **Zenkai**: warps, fades, camera pans, NPC movement, story flags, item grants, music cues and more. 145 opcodes catalogued. | Legacy → Script Editor · Dragon Radar |
| 🎵 **Music & SFX** | Play any of the 44 songs, export them as **XM** or lossless **JSON**, export SFX and instruments as **WAV**, and import edited versions back in. | DBZKit → Sound |
| 🧬 **Party, forms & abilities** | Edit the default party's stats and abilities, add new character forms, add abilities, or create a transformation ability that turns a character into a new form for an EP cost. | DBZKit → Engine tools |
| 🗺️ **Maps** | Browse all 327 maps, paint tiles, edit collision, resize maps, and place, duplicate or delete trigger zones. | Dragon Radar |
| 🧟 **NPCs & enemies** | Place standing or wandering NPCs, script actors and enemies. Their behaviour system (walk, wander, face-and-wait) is fully documented. | Dragon Radar → NPCs |
| 📜 **Quest log** | All 43 quests decoded. Each is just two tiny scripts testing story flags, so you can rewire them. Find every script that touches a flag. | Dragon Radar → Quests |
| 🔧 **Engine patches** | *Keep Goku* after Cell (a one-byte fix), or switch on the game's leftover **Debug Menu** with its Map Test. | DBZKit → Engine tools |
| 🖼️ **Asset viewers** | Portraits, items, title screen, intro, attract mode, credits and misc assets, plus a dump-everything button and a compressed-string decompressor. | DBZKit · Legacy |
| 🔬 **Decompilation** | A growing, readable C++ tree of the game's VM and sound engine, checked against the ROM. | [`src/DBZLOG2`](https://github.com/Arefu/Legacy/tree/master/src/DBZLOG2) |

> **A note on confidence.** This is reverse engineering, so not everything has been play-tested equally. Findings are tagged **HIGH** (decompile and ROM data agree), **MEDIUM** (decompile only) or **LOW** (inferred). Many editing features are verified headlessly against the real ROM (round trips, decoders, running generated code) but **haven't yet been played through in a live emulator**. That includes importing edited music, new sprites, new abilities and most map or NPC edits. Every deep-dive page says which is which, so treat this as a map of the frontier, not a warranty.

```mermaid
flowchart LR
    ROM[("LoG2 ROM<br/>game code ALFE")] --> DBZKit["DBZKit<br/>sprites · sound · engine"]
    ROM --> Radar["Dragon Radar<br/>maps · NPCs · triggers · quests"]
    ROM --> Legacy["Legacy<br/>dialogue · Zenkai scripts"]
    DBZKit --> Save["Save ROM As…"]
    Radar --> Save
    Legacy --> Save
    Save --> Mod(["Your modded ROM"])
```

---

## 🎮 Start here: the right ROM

Everything in this wiki is documented against **one specific dump**:

> **Dragon Ball Z - The Legacy of Goku II (U)(TrashMan)**

```
Game code : ALFE
SHA-256   : 964a967899839740dc59522c7d451cf861e73348c823d7df6065b21a484d11348
```

- If your hash differs but the game code is `ALFE`, the data is *probably* in the same places, so you can gamble on it.
- **Don't use a No-Intro version.** Their patching may have reallocated things.
- You bring your own dump. The tools read the game code from the ROM header to detect it.

> **⚠️ Before you edit.** Tools work on the ROM **in memory** and only write a file when you choose **Save ROM As…**, so save to a *new* filename and keep a clean backup of the original. Note that **edits to the default party only apply to a *new game***. Existing saves keep their own copy of the party.

---

## 🧰 The toolkit

Five projects live in [`DBZKit/`](https://github.com/Arefu/Legacy/tree/master/DBZKit). The apps are Windows Forms programs on **.NET 10** (`net10.0-windows`). Build from source by opening [`DBZKit.slnx`](https://github.com/Arefu/Legacy/blob/master/DBZKit/DBZKit.slnx) in Visual Studio.

| Tool | What it's for |
|---|---|
| [**DBZKit**](https://github.com/Arefu/Legacy/tree/master/DBZKit/DBZKit) | The main workbench. **Sprite editor**, **Sound** tab, **Engine tools** (party, forms, abilities, patches, map-table extender) and viewers for portraits, items, title, intro, attract mode and credits. |
| [**Dragon Radar**](https://github.com/Arefu/Legacy/tree/master/DBZKit/Dragon%20Radar) | The world editor. Map viewer with tile, collision and size editing, NPC and enemy placement, trigger editing (script and dialogue), items and the Quests tab. |
| [**Legacy**](https://github.com/Arefu/Legacy/tree/master/DBZKit/Legacy) | Dialogue browser and editor with live text-box preview, the **Zenkai** script editor and visualizer, character stat and level-threshold view, and the string decompressor. |
| [**DrGero**](https://github.com/Arefu/Legacy/tree/master/DBZKit/DrGero) | The shared engine library behind all of it: ROM I/O, tables, sprites, audio, maps, dialogue, quests. |
| [**Bulma**](https://github.com/Arefu/Legacy/tree/master/DBZKit/Bulma) | Identifies the game from the ROM header and hands it to the right game definition. |

---

## 📜 Zenkai: the game's scripting language

Every cutscene, warp, item gift and quest flip in LoG2 is a tiny program for a bytecode VM. **Zenkai** is a readable language that assembles to and disassembles from those exact bytes, so you can read what the original developers wrote and write your own.

```cpp
var count = StackGetItemCount(0);
if (count) {
    SetPlayerVisible(1);
} else {
    SetPlayerVisible(0);
}
```

Dialogue is even simpler: one line per entry, and `#script:` fires an opcode without a text box.

```
Do you have a Senzu Bean for me?
#script: PickUpItem(5)
Thanks! That should help.
[42] A line spoken by CharacterId 42.
```

**Start reading:** [Script Reference](https://github.com/Arefu/Legacy/wiki/Zenkai-%E2%80%90-Script-Reference) · [Example Scripts](https://github.com/Arefu/Legacy/wiki/Zenkai-Example-Scripts) (decode real ROM scripts byte by byte) · [Variables and if/else](https://github.com/Arefu/Legacy/wiki/Zenkai-Vars-And-If) · [Opcode Table](https://github.com/Arefu/Legacy/wiki/Zenkai-VM-Opcode-Table) · [Dispatch Table](https://github.com/Arefu/Legacy/wiki/Zenkai-VM-Dispatch-Table) · [`OpCodes.csv`](https://github.com/Arefu/Legacy/blob/master/OpCodes.csv)

---

## 🧭 Pick your path

| I want to… | Read this |
|---|---|
| **Recolour or replace sprites** | [Roster, Sprites & Abilities](https://github.com/Arefu/Legacy/blob/master/DBZKit/Roster-and-Abilities.md) · [Graphic Tables](https://github.com/Arefu/Legacy/wiki/Dragon-Ball-Z-%E2%80%90-Legacy-Of-Goku-2-%E2%80%90-Graphic-Tables) |
| **Rewrite dialogue** | [Dialog Format](https://github.com/Arefu/Legacy/blob/master/DBZKit/Dialog_Format.md) · [Trigger & Dialogue Editing](https://github.com/Arefu/Legacy/blob/master/DBZKit/Trigger-and-Dialogue-Editing.md) · [Arena Strings](https://github.com/Arefu/Legacy/wiki/LOG2-Arena-String-Information) · [Character IDs](https://github.com/Arefu/Legacy/wiki/LOG2-Character-IDs) |
| **Script events and cutscenes** | [Zenkai Script Reference](https://github.com/Arefu/Legacy/wiki/Zenkai-%E2%80%90-Script-Reference) · [Bytecode VM Opcodes](https://github.com/Arefu/Legacy/blob/master/DBZKit/BytecodeVM_OpCodes.md) |
| **Edit or export music** | [Audio Notes](https://github.com/Arefu/Legacy/blob/master/DBZKit/Audio-Notes.md) (the full sound-engine breakdown) · [Track Names](https://github.com/Arefu/Legacy/wiki/Dragon-Bal-Z-%E2%80%90-Legacy-of-Goku-2-Music-Track-Names) · [Audio Information](https://github.com/Arefu/Legacy/wiki/Dragon-Ball-Z-%E2%80%90-Legacy-Of-Goku-2-%E2%80%90-Audio-Information) |
| **Change the party or abilities** | [Roster, Sprites & Abilities](https://github.com/Arefu/Legacy/blob/master/DBZKit/Roster-and-Abilities.md) |
| **Build or edit maps** | [Engine Notes](https://github.com/Arefu/Legacy/blob/master/DBZKit/Engine-Notes.md) · [Map Entries](https://github.com/Arefu/Legacy/wiki/Dragon-Ball-Z--Legacy-of-Goku-2-Map-Entries) |
| **Place NPCs and enemies** | [NPC & Enemy Spawning](https://github.com/Arefu/Legacy/blob/master/DBZKit/NPC-and-Enemy-Spawning.md) · [NPC Dialogue & Quests](https://github.com/Arefu/Legacy/blob/master/DBZKit/NPC-Dialog-and-Quests.md) |
| **Rework the quest log** | [The Quest System](https://github.com/Arefu/Legacy/blob/master/DBZKit/Quest-System.md) |
| **Understand how the ROM is packed** | [ROM Start](https://github.com/Arefu/Legacy/wiki/Dragon-Ball-Z-%E2%80%90-Legacy-Of-Goku-2-%E2%80%90-ROM_START) · [Data Compression](https://github.com/Arefu/Legacy/wiki/ROM-Data-Compression) · [Constructor Table](https://github.com/Arefu/Legacy/wiki/Dragon-Ball-Z-%E2%80%90-Legacy-Of-Goku-2-%E2%80%90-Global-CTOR-Table) · [Memory Layout](https://github.com/Arefu/Legacy/wiki/Memory-Structures) |
| **Poke at the Scouter and strings** | [Scouter Information](https://github.com/Arefu/Legacy/wiki/LOG2-Scouter-Information-Section) · [Language Table](https://github.com/Arefu/Legacy/wiki/LOG2-Language-Table) |

> 💡 **The IDA database is the source of truth.** The [`.i64`](https://github.com/Arefu/Legacy/blob/master/1085%20-%20Dragon%20Ball%20Z%20-%20The%20Legacy%20of%20Goku%20II%20%28U%29%28TrashMan%29.gba.i64) changes faster than these pages can keep up. When a page and the database disagree, believe the database.

---

## 📊 LoG2 by the numbers

| | | | |
|---|---|---|---|
| 🗺️ **327** maps | 📜 **43** quests | 🎵 **44** songs | 🔊 **64** sound effects |
| 🥁 **101** instruments | 🧑 **150** character sprites | 🧬 **22** playable forms | 💥 **14** abilities |
| ⚙️ **145** script opcodes | 🧟 **666** enemy placements | 🗣️ **245** town-NPC placements | 🖼️ **115**-entry portrait table |

<details>
<summary><b>What's under the hood (click to expand)</b></summary>

- **Compression.** Assets are packed with [JCALG1](https://github.com/Arefu/Legacy/wiki/ROM-Data-Compression). On boot the game copies the decompressor into IWRAM. Map resources also allow a "stored" (raw) mode, so new data doesn't need a compressor.
- **Sound.** Not Nintendo's m4a. It's the game's own tracker-style software mixer: 8-bit samples at about 16 kHz, 15 music channels, 16 SFX voices.
- **Scripts.** One shared bytecode VM drives cutscenes, dialogue side effects, quest conditions and enemy actions. Numbers are zigzag-encoded varints.
- **Dialogue.** Chained entries of `[NextIndex][Mode][payload]`. Modes cover scripts, plain text, compressed text, `%s`-interpolated text and jumps.
- **Maps.** Each map is a 0x38-byte entry holding triggers, scripts, items, objects, NPCs, music and variations. Collision is a 256×256-tile bitmap.
- **Characters.** Six party slots. A slot's *identity* (sprite, portrait, form) is a row in a display table. *Stats and abilities* belong to the slot.
- **Quests.** Story flags are one bit array in save state. Any script anywhere can set one, and there is no separate "give quest" opcode.

</details>

---

## 🚧 Known unknowns (help wanted)

The frontier, straight from the research notes:

- What triggers an enemy's action object (we know it fires on defeat for at least Cell).
- Dialogue **mode 5 (jump)** isn't safe to author against yet, and there's no confirmed player-choice mechanism.
- Sound-engine pattern effect **2** is still unexplained, and the exact envelope, vibrato, tremolo and slide parameters aren't fully pinned down.
- `layerSlots`, `spriteSheetData` and the `graphicObjects` record layout in map variations.
- Multi-waypoint enemy patrols can't be authored yet.
- Around 1,500 functions are still named `sub_XXXX` in the database. That's a lot of frontier.

Found something? Open an [issue](https://github.com/Arefu/Legacy/issues) or a pull request.

---

## 🗂️ Other games

| | |
|---|---|
| **The Legacy of Goku** | *"If you value what's left of your head, I suggest you stay where you are."* [Soon™](https://github.com/Arefu/Legacy/wiki/The-Legacy-of-Goku) |
| **Buu's Fury** | *"You can take control of my mind and my body, but there's one thing a Saiyan keeps… his pride!"* [Soon™](https://github.com/Arefu/Legacy/wiki/Buus-Fury) |

Cross-game: [ROM Data Compression](https://github.com/Arefu/Legacy/wiki/ROM-Data-Compression).

---

## 🙏 Thanks & references

Special thanks to **@0ff\_\_white** on the Legacy of Goku modding Discord for helping, listening, and aiding the exploration of the Zenkai programming language.

Built on the shoulders of: the [RomHacking.net forum research](https://www.romhacking.net/forum/index.php?topic=36943.0), [JCALG1](https://github.com/jeremycollake/jcalg1) by Jeremy Collake (with thanks to Wisk and Alex O), [GBATEK](https://problemkaputt.de/gbatek.htm), the [NO$GBA docs](https://problemkaputt.de/gbahlp.htm), and IDA Pro 9.3.

*All information is provided as-is, with no express interest in helping any of you understand the madness it took to get here. Welcome anyway.* 🐉