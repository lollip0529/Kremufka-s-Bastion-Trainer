setblock ~ ~1 ~6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-6,integrity:0.01f,name:"bastionbuilder:fast/br/ramp/r0_ov0"}
execute positioned ~ ~1 ~6 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~6 redstone_block
fill ~ ~1 ~6 ~ ~2 ~6 air
setblock ~ ~1 ~6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-6,integrity:0.0001f,name:"bastionbuilder:fast/br/ramp/r0_ov1"}
execute positioned ~ ~1 ~6 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~6 redstone_block
fill ~ ~1 ~6 ~ ~2 ~6 air
