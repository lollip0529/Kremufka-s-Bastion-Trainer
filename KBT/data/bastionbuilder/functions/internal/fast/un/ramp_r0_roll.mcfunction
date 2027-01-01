setblock ~7 ~10 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:-7,posY:-10,posZ:-15,integrity:0.01f,name:"bastionbuilder:fast/un/ramp/r0_ov0"}
execute positioned ~7 ~10 ~15 run function bastionbuilder:internal/fast/seed_sb
setblock ~7 ~11 ~15 redstone_block
fill ~7 ~10 ~15 ~7 ~11 ~15 air
setblock ~7 ~10 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:-7,posY:-10,posZ:-15,integrity:0.0001f,name:"bastionbuilder:fast/un/ramp/r0_ov1"}
execute positioned ~7 ~10 ~15 run function bastionbuilder:internal/fast/seed_sb
setblock ~7 ~11 ~15 redstone_block
fill ~7 ~10 ~15 ~7 ~11 ~15 air
