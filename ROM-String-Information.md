## Scouter Information Section

*Start*: `0x6FD4D7`

*End*:   `0x6F9840`

*Size*:  `0x3C97`

These values show where in the ROM file the scouter information is stored.

## Arena / Quest String Information

I am calling this part of the ROM where all the text boxes for characters are laid out in the ROM. All offsets will be adjusted by 0x80000000 to accommodate the fact that the GBA loads ROMs at this space in memory.

Chronologically the story starts at 0x83B81AC (On Disk 0x3B81AC), it is prefixed by "The End" of the game chronologically which is a bit odd, but that could be a quirk of the packing.

Here is the example of the First chunk of text displayed from the Home Screen.

1. AC813B08 
2. D8813B08 
3. 78823B08
4. 98823B08
5. 18833B08

When you convert these from Big to Little Endian you get the offsets of the string and other information the game requires to draw the information.

1. 083B81AC 
2. 083B81D8 
3. 083B8278
4. 083B8298
5. 083B8318