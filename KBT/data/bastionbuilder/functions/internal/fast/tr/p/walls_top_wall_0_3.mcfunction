setblock ~ ~3 ~-2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-2,name:"bastionbuilder:fast/tr/p/walls_top_wall_0_3"}
setblock ~ ~4 ~-2 redstone_block
setblock ~1 ~ ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:3,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_top_wall_0_3"}
execute positioned ~1 ~ ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~1 ~-4 redstone_block
fill ~1 ~ ~-4 ~1 ~1 ~-4 air
