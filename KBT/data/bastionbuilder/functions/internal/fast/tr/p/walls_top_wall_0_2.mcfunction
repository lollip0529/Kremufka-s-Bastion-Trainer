setblock ~-4 ~3 ~-16 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-7,name:"bastionbuilder:fast/tr/p/walls_top_wall_0_2"}
setblock ~-4 ~4 ~-16 redstone_block
setblock ~-4 ~ ~-22 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:3,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_top_wall_0_2"}
execute positioned ~-4 ~ ~-22 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~1 ~-22 redstone_block
fill ~-4 ~ ~-22 ~-4 ~1 ~-22 air
