setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/walls_bottom_wall_1_0"}
setblock ~ ~1 ~ redstone_block
setblock ~ ~2 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_1_0"}
execute positioned ~ ~2 ~15 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~3 ~15 redstone_block
fill ~ ~2 ~15 ~ ~3 ~15 air
execute positioned ~1 ~6 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~1 ~6 ~5 run function bastionbuilder:internal/place/mobs/piglin
