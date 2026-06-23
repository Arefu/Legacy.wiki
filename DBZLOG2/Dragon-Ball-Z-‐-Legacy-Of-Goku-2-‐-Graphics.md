The ROM structure for GBA games doesn't allow you to create a single 'resource' section, as a result almost all assets are scattered randomly throughout the ROM. So in knowing this, you will basically be out of luck for finding an easy table listing all the objects.

[Game Code](https://problemkaputt.de/gbatek-gba-cartridge-header.htm) ALFE has these resources at these positions, all are accounted for the 0x8* region that ROMs get loaded into by the GBA.

The OBJ and BG Palette respectively are loaded at `081DA6C8`, and `081DA4C8`. They are 2 Byte values in an array of 256 (512 Bytes Total). 


You can find the Dialog Background Images being referenced at `0x083EC9BC`, and has the members `0x083ED3E4`, `0x083ED518`, `0x083EC86C`, and `0x083ED2B0`. You will need to define these as DWORDs and reverse the [Endian](https://en.wikipedia.org/wiki/Endianness) to get the correct offsets, you are then able to decompress them using the game's JCALG implementation. Specification for these tiles is;

```
GBA 8bpp
Width: 160
Height: 64
```

You are able to use [CrystalTile](https://www.romhacking.net/utilities/818/) to view them.
