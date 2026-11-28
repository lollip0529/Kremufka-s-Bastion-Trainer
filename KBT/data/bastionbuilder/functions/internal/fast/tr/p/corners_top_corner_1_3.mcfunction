setblock ~ ~ ~-4 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/corners_top_corner_1_3"}
setblock ~ ~1 ~-4 redstone_block
setblock ~ ~1 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:12,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_top_corner_1_3"}
execute positioned ~ ~1 ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~-4 redstone_block
fill ~ ~1 ~-4 ~ ~2 ~-4 air
