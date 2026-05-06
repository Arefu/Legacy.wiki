Located at the address `0x083EC9D4`, there is a "table" with 115 entries of "Addresses". These are absolute addresses to a compressed Portrait.

```cpp
0, 0, 0, 0, 0, 0, 0, 0, stru_86AF6A4, stru_86AFA08, stru_86AFD20, stru_86B0038, stru_86B0348, stru_86B07F0, stru_86B0C38
tru_86B0F18, stru_86B13C4, stru_86B1738, stru_86B1C18, stru_86B1FE8, stru_86B2404, stru_86B2738, stru_86B2B90
stru_86B3058, stru_86B3478, stru_86B3844, stru_86B3CB8, stru_86B4168, stru_86B46C0, stru_86B4A24, stru_86B4E44
stru_86B5290, stru_86B57F0, stru_86B5E30, stru_86B6184, stru_86B64C4, stru_86B6868, stru_86B6BE4, stru_86B6FC4
stru_86B741C, stru_86B7904, stru_86B7E34, stru_86B8198, stru_86B85F0, stru_86B8970, stru_86B8E2C, stru_86B9190
stru_86B95C4, stru_86B9B0C, stru_86BA028, stru_86BA524, stru_86BAA70, stru_86BAF30, stru_86BB2C0, stru_86BB75C
stru_86BBAE0, stru_86BBE10, stru_86BC180, stru_86BC578, stru_86BC894, stru_86BCBC0, stru_86BCED4, stru_86BD3B0
stru_86BD804, stru_86BDAEC, stru_86BDE20, stru_86BE2F0, stru_86BE6F8, stru_86BEA70, stru_86BEEF4, stru_86BF3A4
stru_86BF8DC, stru_86BFD30, stru_86C018C, stru_86C04E4, stru_86C084C, stru_86C0C10, stru_86C0F74, stru_86C137C
stru_86C1738, stru_86C1B98, stru_86C2028, stru_86C2398, stru_86C2810, stru_86C2C30, stru_86C30C8, stru_86C3438
stru_86C3894, stru_86C3D18, stru_86C40A8, stru_86C442C, stru_86C4938, stru_86C4C04, stru_86C5068, stru_86C5650
stru_86C5A90, stru_86C5E20, stru_86C629C, stru_86C675C, stru_86C6BA4, stru_86C6F24, stru_86C726C, stru_86C7700
stru_86C7BAC, stru_86C7FE8, stru_86C8518, stru_86C8954, stru_86C8D48, stru_86C91F0, stru_86C9558, stru_86C98DC
stru_86C9CA4, stru_86CA034, stru_86CA478, stru_86CA7AC
```

Also located at `0x086ADE24` there is a collection of 50 "Items" that contain pointers to each Item in the Game's sprite, as well as other information relating to it.
An example struct to layer over the byte range is

```cpp
struct Item_Definition
{
    int flags;
    int spriteIds;
    int unk;
    int unk2;
    int unk3;
    Graphic_Item *sprite0;
    int unk4;
    int unk5;
    int unk6;
    Graphic_Item *sprite1;
    Graphic_Item *sprite2;
    Graphic_Item *sprite3;
    void *Func;
    void *Func2;
};
```

Where Graphic_Item can be seen as

```cpp
struct Graphic_Item
{
  BOOL isCompressed;
  int delfatedSize;
  _BYTE portrait[];
};
```

It should be noted that the current Deflate method presumes individual bytes for sizes, so you it will not work if you use these structs from IDA by default, this will be fixed later.
An example from this range looks like this

```cpp
Item_Definition < 0x1010001,   0x950094,       0x10,       0x10, 0x40002000, unk_86D00C0,       0x10,       0x10, 0x40002000, unk_86CEA80, unk_86CDA00, unk_86CC090, sub_800F73C+1, sub_800F3F0+1>;
```
