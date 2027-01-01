setblock ~ ~4 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-4,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/br/ramp/r1_ov0"}
execute positioned ~ ~4 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~5 ~2 redstone_block
fill ~ ~4 ~2 ~ ~5 ~2 air
setblock ~ ~4 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-4,posZ:-2,integrity:0.0001f,name:"bastionbuilder:fast/br/ramp/r1_ov1"}
execute positioned ~ ~4 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~5 ~2 redstone_block
fill ~ ~4 ~2 ~ ~5 ~2 air
