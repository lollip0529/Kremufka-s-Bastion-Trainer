setblock ~ ~1 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/hs/ramp/r3_ov0"}
execute positioned ~ ~1 ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~ redstone_block
fill ~ ~1 ~ ~ ~2 ~ air
setblock ~ ~1 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:0,integrity:0.0001f,name:"bastionbuilder:fast/hs/ramp/r3_ov1"}
execute positioned ~ ~1 ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~ redstone_block
fill ~ ~1 ~ ~ ~2 ~ air
