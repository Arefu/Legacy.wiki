# Sound Effects

These are what the [Debug Menu](https://tcrf.net/Dragon_Ball_Z:_The_Legacy_of_Goku_II#Debug_Menu) calls "Samnples" - They typically play like Ki Blasts, the phone ringing in one of the first few story missions, and so on.

Starting at ROM offset `0x080E15B0`, there is a collection of `64` SFX Samples, these appear in various locations of the gamer. They are stored as raw PCM Data, you are able to load them in Audacity to listen once dumping them, as the following settings:
```
Encoding: Signed 8-Bit PCM
Byte Order: No Endianness
Channels: 1 (Mono)

Start Offset: 0
Amount to Import: 100% (Default)
Sample Rate: 16000Hz
```

The information located a this offset is a table of contents that the game uses to look up where the Sound Bank information actually is, you can apply an Array at this location of size 64 with the type assuming to be similar to:
```cpp
struct SFXDef
{
  void *data;
  unsigned int loop;
  unsigned int freq;
};
```

You will then see similar to this;
```cpp
SFXDef <SFX_01,           1,  0x3E80204E>; 0
SFXDef <SFX_02,           0,  0x3E800D41>; 1
SFXDef <SFX_03,           0,  0x3E800BB5>; 2
SFXDef <SFX_04,           0,  0x3E805250>; 3
SFXDef <SFX_05,           0,  0x3E806280>; 4
```
Where SFX_0X is the address in ROM the Audio Data is, for example, SFX_01 starts at `0x0802DA72`, and is `8270` bytes long, this is calculated by subtracting the next offset in the list to the current one, until the last, then it will reach this table. For example, it starts at `0x80DE70D` and ends at the start of the Contents area at `0x080E15B0`, and has the size of `11939` bytes.

You can view the raw dumped files [here](https://github.com/Arefu/Legacy/tree/master/Assets/DBZLOG2/Audio/SFX), and you can load them in Audacity using the settings above.