setblock ~ ~ ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-10,name:"bastionbuilder:fast/tr/p/walls_top_wall_0_0"}
setblock ~ ~1 ~10 redstone_block
setblock ~ ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:3,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_top_wall_0_0"}
execute positioned ~ ~ ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~1 redstone_block
fill ~ ~ ~1 ~ ~1 ~1 air
