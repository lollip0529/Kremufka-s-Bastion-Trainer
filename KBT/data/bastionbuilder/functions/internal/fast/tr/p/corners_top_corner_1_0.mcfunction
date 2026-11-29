setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/corners_top_corner_1_0"}
setblock ~ ~1 ~ redstone_block
setblock ~ ~ ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:13,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_top_corner_1_0"}
execute positioned ~ ~ ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~4 redstone_block
fill ~ ~ ~4 ~ ~1 ~4 air
