setblock ~ ~ ~-4 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/corners_middle_corner_0_3"}
setblock ~ ~1 ~-4 redstone_block
setblock ~ ~13 ~-2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-9,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_middle_corner_0_3"}
execute positioned ~ ~13 ~-2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~14 ~-2 redstone_block
fill ~ ~13 ~-2 ~ ~14 ~-2 air
