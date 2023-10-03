## Scouter Information Section

*Start*: `0x6FD4D7`

*End*:   `0x6F9840`

*Size*:  `0x3C97`

These values show where in the ROM file the scouter information is stored.

## Arena / Quest String Information

I am calling this part of the ROM where all the text boxes for characters are laid out in the ROM. All offsets will be adjusted by 0x80000000 to accommodate the fact that the GBA loads ROMs at this space in memory.

Chronologically the story strings starts at 0x83B81AC (On Disk 0x3B81AC), it is prefixed by "The End" of the game chronologically which is a bit odd, but that could be a quirk of the packing.

The first Quest/Arena Table of Contents can be found at 0x83B8340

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

all those addresses point to what I am calling a Quest Index, it is the 'order in which this marker' appears in the table, they can be null or random bytes, but seemingly never another address.

1. 083B81AC - Points to the following String in game.
![Sixteen years from the present day...](https://raw.githubusercontent.com/Arefu/Legacy/master/Wiki%20Images/String%20Information/083B81AC.png)

2. 083B81D8 - Is a compressed chunk using [JCALG](https://gist.githubusercontent.com/wisk/e7deaacba9dbea812dc9b9753f7d8ebe/raw/ee7b9ac65baec8564fbc8a488c9a45c836d5719f/.cpp) it points to the String in game.
![Two androids with strength beyond comprehension appeared from out nowhere.](https://github.com/Arefu/Legacy/blob/master/Wiki%20Images/String%20Information/83B81D8_1.png?raw=true)![One by one, the heroes of Earth were destroyed. It is the beginning of a new Era on Earth.](https://github.com/Arefu/Legacy/blob/master/Wiki%20Images/String%20Information/83B81D8_2.png?raw=true)![An Era of Darkness.](https://github.com/Arefu/Legacy/blob/master/Wiki%20Images/String%20Information/83B81D8_3.png?raw=true)

3. 083B8278 - Is code for an animation, though I suspect more realisitically it just drawing sprites and changing color on a loop instead of a proper video/animatioon. You can interject this offset in other quest markers for it to play at in place of it, but it seemingly doesn't rebrighten the screen by default.
![Android Silhouette](https://github.com/Arefu/Legacy/blob/master/Wiki%20Images/String%20Information/83B8278.png?raw=true)

4. 083B8298 - Is another compressed chunk of text, it appears as so in game.
![Trunks and Gohan are the last surviving descendants of a powerful
alien race called the Saiyans.](https://github.com/Arefu/Legacy/blob/master/Wiki%20Images/String%20Information/83B8298_1.png?raw=true)

5. 083B8318 - This rebrightens the screen to allow a transition, it will seemingly loop however if used elsewhere(?)


This example can be difficuilt to spot, but scattered all throughout this part of the ROM onwards is different strings, compressed and not that coincide to "arenas" that are in use by the game, some have their string content prefixed with one or two bytes that can dictate certain information about the forthcoming message.