As-per [GBATEK](https://problemkaputt.de/gbatek.htm) Documentation, the `rom_start` function is located at `0x080000C0`, this is the first instruction located within the ROM starting at the in-memory address of `0x08000000`. This function is responsible for dumping the [JCALG](https://github.com/Arefu/Legacy/blob/master/ROM%20Code/String_DASM.asm) Decompression Method into IWRAM (On-Chip RAM) to allow the Assets of the ROM to be decompressed using the faster RAM.

```cpp
int rom_start()
{
  unsigned int zero;

  __set_CPSR(0x92u);
  __set_CPSR(0x1Fu);
  WAITCNT = 0x4014;
  DMA3SAD = &zero;
  DMA3DAD = 0x3000E7C;
  DMA3CNT_L = 0x85000AA8;
  DMA3SAD = jcalg1_rom_src;
  DMA3DAD = jcalg1_iwram_dst;
  DMA3CNT_L = 0x8400039F;
  return sub_802369C();
}
```

It also handles setting up some CPU Register information through the `__set_CPSR` function, and clears some of the IWRAM. Notably the `0x3000E7C` section.
