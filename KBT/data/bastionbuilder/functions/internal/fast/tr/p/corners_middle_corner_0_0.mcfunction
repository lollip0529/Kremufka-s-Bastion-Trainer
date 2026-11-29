setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/corners_middle_corner_0_0"}
setblock ~ ~1 ~ redstone_block
setblock ~ ~13 ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-9,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_middle_corner_0_0"}
execute positioned ~ ~13 ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~14 ~1 redstone_block
fill ~ ~13 ~1 ~ ~14 ~1 air
