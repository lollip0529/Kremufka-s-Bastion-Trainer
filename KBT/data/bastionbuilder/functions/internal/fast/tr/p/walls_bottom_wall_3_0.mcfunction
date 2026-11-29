setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/walls_bottom_wall_3_0"}
setblock ~ ~1 ~ redstone_block
setblock ~1 ~6 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-2,posZ:7,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_3_0"}
execute positioned ~1 ~6 ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~7 ~ redstone_block
fill ~1 ~6 ~ ~1 ~7 ~ air
execute positioned ~2 ~6 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~2 ~6 ~20 run function bastionbuilder:internal/place/mobs/piglin
