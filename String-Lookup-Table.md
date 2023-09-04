#String Lookup Table

There appears to be a string lookup table that starts at `0x080E2840` through to `0x80E2C4C` that links to a string in the segment below that.

````
ROM:080E2840 dword_80E2840   DCD 0x80E2C50           ; DATA XREF: sub_8000276+30↑o ROM:off_80004F8↑o ...
ROM:080E2844 dword_80E2844   DCD 0x80E2C54           ; DATA XREF: sub_8001B8A+5C↑r
ROM:080E2848 dword_80E2848   DCD 0x80E2C58           ; DATA XREF: sub_8001B8A+4A↑r
ROM:080E284C dword_80E284C   DCD 0x80E2C5B           ; DATA XREF: sub_8000276+34↑r
ROM:080E2850 dword_80E2850   DCD 0x80E2C61           ; DATA XREF: sub_8000276+4E↑r sub_800084A+52↑r
ROM:080E2854 dword_80E2854   DCD 0x80E2C69           ; DATA XREF: sub_800118C+7A↑r
ROM:080E2858 dword_80E2858   DCD 0x80E2C75           ; DATA XREF: sub_800118C+54↑r
ROM:080E285C dword_80E285C   DCD 0x80E2C81           ; DATA XREF: sub_8001068+100↑r
ROM:080E2860 dword_80E2860   DCD 0x80E2C8A           ; DATA XREF: sub_8001B8A+34↑r
ROM:080E2864                 DCD 0x80E2C97
ROM:080E2868                 DCD 0x80E2CA0
ROM:080E286C                 DCD 0x80E2CAB
ROM:080E2870                 DCD 0x80E2CBB
ROM:080E2874                 DCD 0x80E2CC8
ROM:080E2878                 DCD 0x80E2CD0
ROM:080E287C                 DCD 0x80E2CD8
ROM:080E2880                 DCD 0x80E2CDD
ROM:080E2884                 DCD 0x80E2CE4
ROM:080E2888                 DCD 0x80E2CEA
ROM:080E288C                 DCD 0x80E2CF0
ROM:080E2890                 DCD 0x80E2CF5
ROM:080E2894                 DCD 0x80E2CFC
ROM:080E2898                 DCD 0x80E2D03
ROM:080E289C                 DCD 0x80E2D15
ROM:080E28A0                 DCD 0x80E2D1C
ROM:080E28A4                 DCD 0x80E2D25
ROM:080E28A8                 DCD 0x80E2D2F
ROM:080E28AC                 DCD 0x80E2D32
ROM:080E28B0                 DCD 0x80E2D35
ROM:080E28B4                 DCD 0x80E2D39
ROM:080E28B8                 DCD 0x80E2D3D
ROM:080E28BC                 DCD 0x80E2D41
ROM:080E28C0                 DCD 0x80E2D45
ROM:080E28C4                 DCD 0x80E2D4A
ROM:080E28C8                 DCD 0x80E2D4E
ROM:080E28CC                 DCD 0x80E2D55
ROM:080E28D0                 DCD 0x80E2D5D
ROM:080E28D4                 DCD 0x80E2D65
ROM:080E28D8                 DCD 0x80E2D6D
ROM:080E28DC                 DCD 0x80E2D75
ROM:080E28E0                 DCD 0x80E2D7E
ROM:080E28E4                 DCD 0x80E2D87
ROM:080E28E8                 DCD 0x80E2D90
ROM:080E28EC                 DCD 0x80E2DA1
ROM:080E28F0                 DCD 0x80E2DB0
ROM:080E28F4                 DCD 0x80E2DC3
ROM:080E28F8                 DCD 0x80E2DCB
ROM:080E28FC                 DCD 0x80E2DE1
ROM:080E2900                 DCD 0x80E2DF4
ROM:080E2904                 DCD 0x80E2DFA
ROM:080E2908                 DCD 0x80E2E02
ROM:080E290C                 DCD 0x80E2E09
ROM:080E2910                 DCD 0x80E2E10
ROM:080E2914                 DCD 0x80E2E15
ROM:080E2918                 DCD 0x80E2E1D
ROM:080E291C                 DCD 0x80E2E23
ROM:080E2920                 DCD 0x80E2E2B
ROM:080E2924                 DCD 0x80E2E32
ROM:080E2928                 DCD 0x80E2E39
ROM:080E292C                 DCD 0x80E2E3E
ROM:080E2930                 DCD 0x80E2E46
ROM:080E2934                 DCD 0x80E2E52
ROM:080E2938                 DCD 0x80E2E67
ROM:080E293C                 DCD 0x80E2E73
ROM:080E2940                 DCD 0x80E2E88
ROM:080E2944                 DCD 0x80E2E94
ROM:080E2948                 DCD 0x80E2EA9
ROM:080E294C                 DCD 0x80E2EB5
ROM:080E2950                 DCD 0x80E2EC7
ROM:080E2954                 DCD 0x80E2ED3
ROM:080E2958                 DCD 0x80E2EE5
ROM:080E295C                 DCD 0x80E2EF1
ROM:080E2960                 DCD 0x80E2F03
ROM:080E2964                 DCD 0x80E2F0F
ROM:080E2968                 DCD 0x80E2F25
ROM:080E296C                 DCD 0x80E2F31
ROM:080E2970                 DCD 0x80E2F47
ROM:080E2974                 DCD 0x80E2F53
ROM:080E2978                 DCD 0x80E2F69
ROM:080E297C                 DCD 0x80E2F7A
ROM:080E2980                 DCD 0x80E2F97
ROM:080E2984                 DCD 0x80E2FA9
ROM:080E2988                 DCD 0x80E2FC7
ROM:080E298C                 DCD 0x80E2FD8
ROM:080E2990                 DCD 0x80E2FF5
ROM:080E2994                 DCD 0x80E3006
ROM:080E2998                 DCD 0x80E3023
ROM:080E299C                 DCD 0x80E3035
ROM:080E29A0                 DCD 0x80E3053
ROM:080E29A4                 DCD 0x80E3064
ROM:080E29A8                 DCD 0x80E3081
ROM:080E29AC                 DCD 0x80E308C
ROM:080E29B0                 DCD 0x80E30A7
ROM:080E29B4                 DCD 0x80E30B3
ROM:080E29B8                 DCD 0x80E30C8
ROM:080E29BC                 DCD 0x80E30CE
ROM:080E29C0                 DCD 0x80E30DF
ROM:080E29C4                 DCD 0x80E30EA
ROM:080E29C8                 DCD 0x80E3106
ROM:080E29CC                 DCD 0x80E3110
ROM:080E29D0                 DCD 0x80E311E
ROM:080E29D4                 DCD 0x80E3125
ROM:080E29D8                 DCD 0x80E313D
ROM:080E29DC                 DCD 0x80E3145
ROM:080E29E0                 DCD 0x80E3158
ROM:080E29E4                 DCD 0x80E3165
ROM:080E29E8                 DCD 0x80E318A
ROM:080E29EC                 DCD 0x80E3197
ROM:080E29F0                 DCD 0x80E318A
ROM:080E29F4                 DCD 0x80E3197
ROM:080E29F8                 DCD 0x80E31BD
ROM:080E29FC                 DCD 0x80E31C9
ROM:080E2A00                 DCD 0x80E31E0
ROM:080E2A04                 DCD 0x80E31EC
ROM:080E2A08                 DCD 0x80E3203
ROM:080E2A0C                 DCD 0x80E3212
ROM:080E2A10                 DCD 0x80E322C
ROM:080E2A14                 DCD 0x80E323A
ROM:080E2A18                 DCD 0x80E3256
ROM:080E2A1C                 DCD 0x80E323A
ROM:080E2A20                 DCD 0x80E3264
ROM:080E2A24                 DCD 0x80E323A
ROM:080E2A28                 DCD 0x80E3272
ROM:080E2A2C                 DCD 0x80E323A
ROM:080E2A30                 DCD 0x80E3280
ROM:080E2A34                 DCD 0x80E323A
ROM:080E2A38                 DCD 0x80E328E
ROM:080E2A3C                 DCD 0x80E323A
ROM:080E2A40                 DCD 0x80E329C
ROM:080E2A44                 DCD 0x80E323A
ROM:080E2A48                 DCD 0x80E32AA
ROM:080E2A4C                 DCD 0x80E32B8
ROM:080E2A50                 DCD 0x80E32D9
ROM:080E2A54                 DCD 0x80E32E2
ROM:080E2A58                 DCD 0x80E32F3
ROM:080E2A5C                 DCD 0x80E32F8
ROM:080E2A60                 DCD 0x80E331C
ROM:080E2A64                 DCD 0x80E3325
ROM:080E2A68                 DCD 0x80E333E
ROM:080E2A6C                 DCD 0x80E3348
ROM:080E2A70                 DCD 0x80E335D
ROM:080E2A74                 DCD 0x80E3348
ROM:080E2A78                 DCD 0x80E3366
ROM:080E2A7C                 DCD 0x80E3370
ROM:080E2A80                 DCD 0x80E3385
ROM:080E2A84                 DCD 0x80E338A
ROM:080E2A88                 DCD 0x80E33A1
ROM:080E2A8C                 DCD 0x80E33A6
ROM:080E2A90                 DCD 0x80E30A7
ROM:080E2A94                 DCD 0x80E33BB
ROM:080E2A98                 DCD 0x80E33D6
ROM:080E2A9C                 DCD 0x80E33E3
ROM:080E2AA0                 DCD 0x80E3405
ROM:080E2AA4                 DCD 0x80E341A
ROM:080E2AA8                 DCD 0x80E343E
ROM:080E2AAC                 DCD 0x80E341A
ROM:080E2AB0                 DCD 0x80E3454
ROM:080E2AB4                 DCD 0x80E3462
ROM:080E2AB8                 DCD 0x80E346D
ROM:080E2ABC                 DCD 0x80E3477
ROM:080E2AC0                 DCD 0x80E3488
ROM:080E2AC4                 DCD 0x80E3494
ROM:080E2AC8                 DCD 0x80E34A1
ROM:080E2ACC                 DCD 0x80E3522
ROM:080E2AD0                 DCD 0x80E35AD
ROM:080E2AD4                 DCD 0x80E364A
ROM:080E2AD8                 DCD 0x80E36E6
ROM:080E2ADC                 DCD 0x80E3773
ROM:080E2AE0                 DCD 0x80E3780
ROM:080E2AE4                 DCD 0x80E3794
ROM:080E2AE8                 DCD 0x80E379D
ROM:080E2AEC                 DCD 0x80E37AC
ROM:080E2AF0                 DCD 0x80E37B7
ROM:080E2AF4                 DCD 0x80E3876
ROM:080E2AF8                 DCD 0x80E38E9
ROM:080E2AFC                 DCD 0x80E3970
ROM:080E2B00                 DCD 0x80E39BA
ROM:080E2B04                 DCD 0x80E37AC
ROM:080E2B08                 DCD 0x80E3A0E
ROM:080E2B0C                 DCD 0x80E3A1B
ROM:080E2B10                 DCD 0x80E3A28
ROM:080E2B14                 DCD 0x80E3A34
ROM:080E2B18                 DCD 0x80E39BA
ROM:080E2B1C                 DCD 0x80E3A40
ROM:080E2B20                 DCD 0x80E3A7B
ROM:080E2B24                 DCD 0x80E3AD8
ROM:080E2B28                 DCD 0x80E3B32
ROM:080E2B2C                 DCD 0x80E3BEA
ROM:080E2B30                 DCD 0x80E3BF8
ROM:080E2B34                 DCD 0x80E3C06
ROM:080E2B38                 DCD 0x80E3C10
ROM:080E2B3C                 DCD 0x80E3C24
ROM:080E2B40                 DCD 0x80E3C3F
ROM:080E2B44                 DCD 0x80E3C4E
ROM:080E2B48                 DCD 0x80E3C5F
ROM:080E2B4C                 DCD 0x80E3C6D
ROM:080E2B50                 DCD 0x80E3C7C
ROM:080E2B54                 DCD 0x80E3C8A
ROM:080E2B58                 DCD 0x80E3C94
ROM:080E2B5C                 DCD 0x80E3C9F
ROM:080E2B60                 DCD 0x80E3CAF
ROM:080E2B64                 DCD 0x80E3CBC
ROM:080E2B68                 DCD 0x80E3CD1
ROM:080E2B6C                 DCD 0x80E3CE0
ROM:080E2B70                 DCD 0x80E3CF2
ROM:080E2B74                 DCD 0x80E3D04
ROM:080E2B78                 DCD 0x80E3D16
ROM:080E2B7C                 DCD 0x80E3D21
ROM:080E2B80                 DCD 0x80E3D2D
ROM:080E2B84                 DCD 0x80E3D43
ROM:080E2B88                 DCD 0x80E3D51
ROM:080E2B8C                 DCD 0x80E3D5D
ROM:080E2B90                 DCD 0x80E3D6B
ROM:080E2B94                 DCD 0x80E3D7A
ROM:080E2B98                 DCD 0x80E3D88
ROM:080E2B9C                 DCD 0x80E3D96
ROM:080E2BA0                 DCD 0x80E3D9D
ROM:080E2BA4                 DCD 0x80E3DB1
ROM:080E2BA8                 DCD 0x80E3DC7
ROM:080E2BAC                 DCD 0x80E3DD7
ROM:080E2BB0                 DCD 0x80E3DEA
ROM:080E2BB4                 DCD 0x80E2C50
ROM:080E2BB8                 DCD 0x80E3DF4
ROM:080E2BBC                 DCD 0x80E3E07
ROM:080E2BC0                 DCD 0x80E3E1B
ROM:080E2BC4                 DCD 0x80E3E32
ROM:080E2BC8                 DCD 0x80E3E45
ROM:080E2BCC                 DCD 0x80E3E59
ROM:080E2BD0                 DCD 0x80E3E6D
ROM:080E2BD4                 DCD 0x80E3E7B
ROM:080E2BD8                 DCD 0x80E3E87
ROM:080E2BDC                 DCD 0x80E3E99
ROM:080E2BE0                 DCD 0x80E3EA6
ROM:080E2BE4                 DCD 0x80E3EAD
ROM:080E2BE8                 DCD 0x80E3EBD
ROM:080E2BEC                 DCD 0x80E3ED0
ROM:080E2BF0                 DCD 0x80E3EE3
ROM:080E2BF4                 DCD 0x80E3EF5
ROM:080E2BF8                 DCD 0x80E3F04
ROM:080E2BFC                 DCD 0x80E3F1A
ROM:080E2C00                 DCD 0x80E3F2A
ROM:080E2C04                 DCD 0x80E3F3F
ROM:080E2C08                 DCD 0x80E3F54
ROM:080E2C0C                 DCD 0x80E3F69
ROM:080E2C10                 DCD 0x80E3F7A
ROM:080E2C14                 DCD 0x80E3F8D
ROM:080E2C18                 DCD 0x80E3FA4
ROM:080E2C1C                 DCD 0x80E3FAE
ROM:080E2C20                 DCD 0x80E3FBF
ROM:080E2C24                 DCD 0x80E3FD2
ROM:080E2C28                 DCD 0x80E3FE3
ROM:080E2C2C                 DCD 0x80E3FF2
ROM:080E2C30                 DCD 0x80E4003
ROM:080E2C34                 DCD 0x80E400D
ROM:080E2C38                 DCD 0x80E4017
ROM:080E2C3C                 DCD 0x80E4029
ROM:080E2C40                 DCD 0x80E403F
ROM:080E2C44                 DCD 0x80E4056
ROM:080E2C48                 DCD 0x80E406D
ROM:080E2C4C                 DCD 0x80E407F
ROM:080E2C50                 DCB "***",0
ROM:080E2C54                 DCB "Yes",0
ROM:080E2C58                 DCB "No",0
ROM:080E2C5B                 DCB "Start",0
ROM:080E2C61                 DCB "Options",0
ROM:080E2C69                 DCB "Select Game",0
ROM:080E2C75                 DCB "Delete Game",0
ROM:080E2C81                 DCB "New Game",0
ROM:080E2C8A                 DCB "Delete Game?",0
ROM:080E2C97                 DCB "Language",0        ; Unsued?
ROM:080E2CA0                 DCB "Text Speed",0
ROM:080E2CAB                 DCB "Sound FX Volume",0
ROM:080E2CBB                 DCB "Music Volume",0
ROM:080E2CC8                 DCB "Credits",0
ROM:080E2CD0                 DCB "Journal",0
ROM:080E2CD8                 DCB "Exit",0
ROM:080E2CDD                 DCB "Status",0
ROM:080E2CE4                 DCB "Items",0
ROM:080E2CEA                 DCB "Sleep",0
ROM:080E2CF0                 DCB "Save",0
ROM:080E2CF5                 DCB "Switch",0
ROM:080E2CFC                 DCB "Cancel",0
ROM:080E2D03                 DCB "Switch Characters",0
ROM:080E2D15                 DCB "Quests",0
ROM:080E2D1C                 DCB "Finished",0
ROM:080E2D25                 DCB "Level: %d",0
ROM:080E2D2F                 DCB "HP",0
ROM:080E2D32                 DCB "EP",0
ROM:080E2D35                 DCB "STR",0
ROM:080E2D39                 DCB "POW",0
ROM:080E2D3D                 DCB "END",0
ROM:080E2D41                 DCB "EXP",0
ROM:080E2D45                 DCB "NEXT",0
ROM:080E2D4A                 DCB "???",0
ROM:080E2D4E                 DCB "HP: %d",0
ROM:080E2D55                 DCB "HP: ???",0
ROM:080E2D5D                 DCB "STR: %d",0
ROM:080E2D65                 DCB "POW: %d",0
ROM:080E2D6D                 DCB "END: %d",0
ROM:080E2D75                 DCB "STR: ???",0
ROM:080E2D7E                 DCB "POW: ???",0
ROM:080E2D87                 DCB "END: ???",0
ROM:080E2D90                 DCB "No",0xA,"Portrait",0xA,"Data",0
ROM:080E2DA1                 DCB "Database Empty",0
ROM:080E2DB0                 DCB "Inventory is Empty",0
ROM:080E2DC3                 DCB "Use %s?",0
ROM:080E2DCB                 DCB "No Quests Outstanding",0
ROM:080E2DE1                 DCB "No Quests Finished",0
ROM:080E2DF4                 DCB "Gohan",0
ROM:080E2DFA                 DCB "Piccolo",0
ROM:080E2E02                 DCB "Vegeta",0
ROM:080E2E09                 DCB "Trunks",0
ROM:080E2E10                 DCB "Goku",0
ROM:080E2E15                 DCB "Hercule",0
ROM:080E2E1D                 DCB "GOHAN",0
ROM:080E2E23                 DCB "PICCOLO",0
ROM:080E2E2B                 DCB "VEGETA",0
ROM:080E2E32                 DCB "TRUNKS",0
ROM:080E2E39                 DCB "GOKU",0
ROM:080E2E3E                 DCB "HERCULE",0
ROM:080E2E46                 DCB "STR Cap. +1",0
ROM:080E2E52                 DCB "Raises Strength by 1",0
ROM:080E2E67                 DCB "STR Cap. +3",0
ROM:080E2E73                 DCB "Raises Strength by 3",0
ROM:080E2E88                 DCB "STR Cap. +5",0
ROM:080E2E94                 DCB "Raises Strength by 5",0
ROM:080E2EA9                 DCB "PWR Cap. +1",0
ROM:080E2EB5                 DCB "Raises Power by 1",0
ROM:080E2EC7                 DCB "PWR Cap. +3",0
ROM:080E2ED3                 DCB "Raises Power by 3",0
ROM:080E2EE5                 DCB "PWR Cap. +5",0
ROM:080E2EF1                 DCB "Raises Power by 5",0
ROM:080E2F03                 DCB "END Cap. +1",0
ROM:080E2F0F                 DCB "Raises Endurance by 1",0
ROM:080E2F25                 DCB "END Cap. +3",0
ROM:080E2F31                 DCB "Raises Endurance by 3",0
ROM:080E2F47                 DCB "END Cap. +5",0
ROM:080E2F53                 DCB "Raises Endurance by 5",0
ROM:080E2F69                 DCB "HealthBonusSmall",0
ROM:080E2F7A                 DCB "HealthBonusSmall Description",0
ROM:080E2F97                 DCB "HealthBonusMedium",0
ROM:080E2FA9                 DCB "HealthBonusMedium Description",0
ROM:080E2FC7                 DCB "HealthBonusLarge",0
ROM:080E2FD8                 DCB "HealthBonusLarge Description",0
ROM:080E2FF5                 DCB "EnergyBonusSmall",0
ROM:080E3006                 DCB "EnergyBonusSmall Description",0
ROM:080E3023                 DCB "EnergyBonusMedium",0
ROM:080E3035                 DCB "EnergyBonusMedium Description",0
ROM:080E3053                 DCB "EnergyBonusLarge",0
ROM:080E3064                 DCB "EnergyBonusLarge Description",0
ROM:080E3081                 DCB "Senzu Bean",0
ROM:080E308C                 DCB "Restores Health and Energy",0
ROM:080E30A7                 DCB "Golden Cap.",0
ROM:080E30B3                 DCB "A mysterious Capsule",0
ROM:080E30C8                 DCB "Album",0
ROM:080E30CE                 DCB "Eyes of the Lion",0
ROM:080E30DF                 DCB "Club Sand.",0
ROM:080E30EA                 DCB "Hercule's favorite sandwich",0
ROM:080E3106                 DCB "Newspaper",0
ROM:080E3110                 DCB "Today's paper",0
ROM:080E311E                 DCB "Cookie",0
ROM:080E3125                 DCB "Cookie from Mrs. Briefs",0
ROM:080E313D                 DCB "Scouter",0
ROM:080E3145                 DCB "Information device",0
ROM:080E3158                 DCB "Scouter Note",0
ROM:080E3165                 DCB "Take this to Circuit Shack for Bulma",0
ROM:080E318A                 DCB "Scouter Part",0
ROM:080E3197                 DCB "Bulma needs this part for the scouter",0
ROM:080E31BD                 DCB "Apt. A Card",0
ROM:080E31C9                 DCB "WC Apartments A Access",0
ROM:080E31E0                 DCB "Apt. B Card",0
ROM:080E31EC                 DCB "WC Apartments B Access",0
ROM:080E3203                 DCB "Missing Nameks",0
ROM:080E3212                 DCB "Find all 7 missing Nameks",0
ROM:080E322C                 DCB "Dragon Ball 1",0
ROM:080E323A                 DCB "Find the seven Dragon Balls",0
ROM:080E3256                 DCB "Dragon Ball 2",0
ROM:080E3264                 DCB "Dragon Ball 3",0
ROM:080E3272                 DCB "Dragon Ball 4",0
ROM:080E3280                 DCB "Dragon Ball 5",0
ROM:080E328E                 DCB "Dragon Ball 6",0
ROM:080E329C                 DCB "Dragon Ball 7",0
ROM:080E32AA                 DCB "Grandpa's Key",0
ROM:080E32B8                 DCB "The key to Grandpa Gohan's house",0
ROM:080E32D9                 DCB "Mathbook",0
ROM:080E32E2                 DCB "Gohan's mathbook",0
ROM:080E32F3                 DCB "Rune",0
ROM:080E32F8                 DCB "Ancient stone rune of the dinosaurs",0
ROM:080E331C                 DCB "City Key",0
ROM:080E3325                 DCB "Return this to the Mayor",0
ROM:080E333E                 DCB "Blue Card",0
ROM:080E3348                 DCB "Capsule Corp. Access",0
ROM:080E335D                 DCB "Red Card",0
ROM:080E3366                 DCB "Autograph",0
ROM:080E3370                 DCB "'Your Hero, Hercule'",0
ROM:080E3385                 DCB "Fish",0
ROM:080E338A                 DCB "Korin's favorite snack",0
ROM:080E33A1                 DCB "Bait",0
ROM:080E33A6                 DCB "Quality fishing bait",0
ROM:080E33BB                 DCB "Use to enter the World Map",0
ROM:080E33D6                 DCB "Dragon Radar",0
ROM:080E33E3                 DCB "Reveals the Dragon Ball locations",0
ROM:080E3405                 DCB "Special Melee Attack",0
ROM:080E341A                 DCB "This technique is not available yet",0
ROM:080E343E                 DCB "Special Energy Attack",0
ROM:080E3454                 DCB "Special Melee",0
ROM:080E3462                 DCB "Super Kick",0
ROM:080E346D                 DCB "Whirlspin",0
ROM:080E3477                 DCB "Two-Handed Smash",0
ROM:080E3488                 DCB "Cross Slash",0
ROM:080E3494                 DCB "Flurry Punch",0
ROM:080E34A1                 DCB "Hold down the A Button and allow it to charge.  When the attack "
ROM:080E34A1                 DCB "is charged let the A Button go, and you will do a powerful kick."
ROM:080E34A1                 DCB 0
ROM:080E3522                 DCB "Hold down the A Button and allow it to charge.  When the attack "
ROM:080E3522                 DCB "is charged let the A Button go, and you will do a powerful spinn"
ROM:080E3522                 DCB "ing punch.",0
ROM:080E35AD                 DCB "Hold down the A Button and allow it to charge.  When the attack "
ROM:080E35AD                 DCB "is charged let the A Button go, and you will slam down your fist"
ROM:080E35AD                 DCB "s with a devastating effect.",0
ROM:080E364A                 DCB "Hold down the A Button and allow it to charge.  When the attack "
ROM:080E364A                 DCB "is charged let the A Button go, and you will do a powerful slash"
ROM:080E364A                 DCB "ing attack with your sword!",0
ROM:080E36E6                 DCB "Hold down the A Button and allow it to charge.  When the attack "
ROM:080E36E6                 DCB "is charged let the A Button go, and you will let loose a barrage"
ROM:080E36E6                 DCB " of punches!",0
ROM:080E3773                 DCB "Masenko Ball",0
ROM:080E3780                 DCB "Special Beam Cannon",0
ROM:080E3794                 DCB "Big Bang",0
ROM:080E379D                 DCB "Burning Attack",0
ROM:080E37AC                 DCB "Kamehameha",0
ROM:080E37B7                 DCB "This is an energy attack that is launched on an arc and explodes"
ROM:080E37B7                 DCB " upon hitting the ground.  To use this attack press the B Button"
ROM:080E37B7                 DCB ".  Hold down the B Button to increase the range of the attack.",0
ROM:080E3876                 DCB "This is a powerful energy beam that will pass through enemies.  "
ROM:080E3876                 DCB "Holding down the B Button will sustain the attack.",0
ROM:080E38E9                 DCB "This attack fires a destructive blast of exploding energy.  Hold"
ROM:080E38E9                 DCB "ing down the B Button will charge the attack, making it more pow"
ROM:080E38E9                 DCB "erful.",0
ROM:080E3970                 DCB "This energy attack will stun any enemy, making them temporarily "
ROM:080E3970                 DCB "immobile.",0
ROM:080E39BA                 DCB "This is a powerful energy beam.  Holding down the B Button will "
ROM:080E39BA                 DCB "sustain the attack.",0
ROM:080E3A0E                 DCB "Scatter Shot",0
ROM:080E3A1B                 DCB "Energy Punch",0
ROM:080E3A28                 DCB "Sword Blast",0
ROM:080E3A34                 DCB "Spirit Bomb",0
ROM:080E3A40                 DCB "This attack fires three energy blasts that spread outward.",0
ROM:080E3A7B                 DCB "This attack is a powerful punch that is charged with energy.  Ea"
ROM:080E3A7B                 DCB "ch punch drains your energy.",0
ROM:080E3AD8                 DCB "This attack will make Trunks swing his sword in tandem with a de"
ROM:080E3AD8                 DCB "structive wave of energy.",0
ROM:080E3B32                 DCB "This attack creates a giant bomb of energy with a large blast ra"
ROM:080E3B32                 DCB "dius.  Holding down the B Button will charge the attack, making "
ROM:080E3B32                 DCB "it more powerful.  Nearby enemies will also be stunned.",0
ROM:080E3BEA                 DCB "Amenbo Island",0
ROM:080E3BF8                 DCB "Antique Store",0
ROM:080E3C06                 DCB "Big Mouth",0
ROM:080E3C10                 DCB "Capsule Corporation",0
ROM:080E3C24                 DCB "Capsule Corporation Atrium",0
ROM:080E3C3F                 DCB "Capsule Ship 3",0
ROM:080E3C4E                 DCB "Cell Games Arena",0
ROM:080E3C5F                 DCB "Center Desert",0
ROM:080E3C6D                 DCB "Chazke Village",0
ROM:080E3C7C                 DCB "Circuit Shack",0
ROM:080E3C8A                 DCB "City Hall",0
ROM:080E3C94                 DCB "Deep Space",0
ROM:080E3C9F                 DCB "Dende's Lookout",0
ROM:080E3CAF                 DCB "Doctor Vinyl",0
ROM:080E3CBC                 DCB "Dr. Briefs' Workshop",0
ROM:080E3CD1                 DCB "Dr. Gero's Lab",0
ROM:080E3CE0                 DCB "East District 439",0
ROM:080E3CF2                 DCB "East Of West City",0
ROM:080E3D04                 DCB "Electronics Store",0
ROM:080E3D16                 DCB "Gingertown",0
ROM:080E3D21                 DCB "Goku's Home",0
ROM:080E3D2D                 DCB "Grandpa Gohan's House",0
ROM:080E3D43                 DCB "Haunted Swamp",0
ROM:080E3D51                 DCB "Island City",0
ROM:080E3D5D                 DCB "Jungle Temple",0
ROM:080E3D6B                 DCB "Kami's Lookout",0
ROM:080E3D7A                 DCB "Kami's Palace",0
ROM:080E3D88                 DCB "Korin's Tower",0
ROM:080E3D96                 DCB "Market",0
ROM:080E3D9D                 DCB "Master Roshi's Home",0
ROM:080E3DB1                 DCB "Master Roshi's Island",0
ROM:080E3DC7                 DCB "Mushroom Cavern",0
ROM:080E3DD7                 DCB "Mysterious Caverns",0
ROM:080E3DEA                 DCB "New Namek",0
ROM:080E3DF4                 DCB "Northern Mountains",0
ROM:080E3E07                 DCB "Northern Wastelands",0
ROM:080E3E1B                 DCB "Outside Chazke Village",0
ROM:080E3E32                 DCB "Outside Gingertown",0
ROM:080E3E45                 DCB "Outside Goku's Home",0
ROM:080E3E59                 DCB "Outside Pepper Town",0
ROM:080E3E6D                 DCB "Papaya Island",0
ROM:080E3E7B                 DCB "Pepper Town",0
ROM:080E3E87                 DCB "Private Residence",0
ROM:080E3E99                 DCB "River Canyon",0
ROM:080E3EA6                 DCB "Sasebo",0
ROM:080E3EAD                 DCB "Snowy Highlands",0
ROM:080E3EBD                 DCB "Southern Continent",0
ROM:080E3ED0                 DCB "South Of West City",0
ROM:080E3EE3                 DCB "South Sea Islands",0
ROM:080E3EF5                 DCB "Sparring Arena",0
ROM:080E3F04                 DCB "The Briefs' Residence",0
ROM:080E3F1A                 DCB "The Celebration",0
ROM:080E3F2A                 DCB "The Cell Games Arena",0
ROM:080E3F3F                 DCB "The Cosper Residence",0
ROM:080E3F54                 DCB "The Hauser Residence",0
ROM:080E3F69                 DCB "The Mayor's Home",0
ROM:080E3F7A                 DCB "The Pine Mountains",0
ROM:080E3F8D                 DCB "The Springer Residence",0
ROM:080E3FA4                 DCB "The World",0
ROM:080E3FAE                 DCB "The ZZTV Studios",0
ROM:080E3FBF                 DCB "Triceratops Jungle",0
ROM:080E3FD2                 DCB "Tropical Islands",0
ROM:080E3FE3                 DCB "Vinnie's House",0
ROM:080E3FF2                 DCB "Warlord's Domain",0
ROM:080E4003                 DCB "Wasteland",0
ROM:080E400D                 DCB "West City",0
ROM:080E4017                 DCB "West City Airport",0
ROM:080E4029                 DCB "West City Antiquities",0
ROM:080E403F                 DCB "West City Apartments A",0
ROM:080E4056                 DCB "West City Apartments B",0
ROM:080E406D                 DCB "West City Highway",0
ROM:080E407F                 DCB "Yunzabit Heights",0
```