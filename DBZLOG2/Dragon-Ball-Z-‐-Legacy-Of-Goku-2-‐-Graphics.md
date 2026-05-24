The ROM structure for GBA games doesn't allow you to create a single 'resource' section, as a result almost all assets are scattered randomly throughout the ROM.
You can find the Dialog Background Images being referenced at `0x083EC9BC`, and has the members `0x083ED3E4`, `0x083ED518`, `0x083EC86C`, and `0x083ED2B0`. You will need to define these as DWORDs and reverse the [Endian](https://en.wikipedia.org/wiki/Endianness) to get the correct offsets, you are then able to decompress them using the game's JCALG implementation. Specification for these tiles is;

```
GBA 8bpp
Width: 160
Height: 64
```

You are able to use [CrystalTile](https://www.romhacking.net/utilities/818/) to view them.
