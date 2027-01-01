setblock ~1 ~10 ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:-3,posY:-10,posZ:-7,integrity:0.01f,name:"bastionbuilder:fast/hs/ramp/r1_ov0"}
execute positioned ~1 ~10 ~7 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~11 ~7 redstone_block
fill ~1 ~10 ~7 ~1 ~11 ~7 air
setblock ~1 ~10 ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:-3,posY:-10,posZ:-7,integrity:0.0001f,name:"bastionbuilder:fast/hs/ramp/r1_ov1"}
execute positioned ~1 ~10 ~7 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~11 ~7 redstone_block
fill ~1 ~10 ~7 ~1 ~11 ~7 air
