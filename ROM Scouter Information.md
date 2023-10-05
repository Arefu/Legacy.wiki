## Scouter Information Section

*Start*: `0x86F8E40`

The scouter information starts entirely here, it is prefixed by a "table of contents" as I like to call it.

The first bytes found at this address are:
>40986F08 4A986F08 07000000 00000000 01000000

if we flip the endian of these bytes and trim the fat we get a picture.
>86F9840 86F984A 7 0 1  


These values are seeminlg broken down to the following.
* 86F9840 - Is the offset to where the "Title" of the scouter entry is located.
* 86F984A - Is the offset to where the "Description" of the scouter entry is located.
* 7 - Unk (Postion?)
* 0 - Character ID Image to Show(?)
* 1 - Unk