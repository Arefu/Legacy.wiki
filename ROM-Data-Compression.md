This game uses [JCALG1](https://gist.github.com/wisk/e7deaacba9dbea812dc9b9753f7d8ebe) (Thanks Wisk & Alex O). The library and more information can be also found on [Jeremy Collake's](https://github.com/jeremycollake/jcalg1) GitHub, apparently Jeffery Lim or Adam Leggett have connections.

This is based on previous research done by various members on the RomHacking forum
https://www.romhacking.net/forum/index.php?topic=36943.0


Also, when attempting to read certain data in the rom it appears that code at 0x03000000 starts unpacking with [JCALG](https://github.com/Arefu/DBZLOG2/blob/master/ROM%20Code/String_DASM.asm).

However, I am yet to work out what handles the sprites, let alone sound but I suspect much of it is compressed the same way.