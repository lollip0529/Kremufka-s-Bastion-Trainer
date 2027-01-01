setblock ~ ~14 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-14,posZ:-15,integrity:0.01f,name:"bastionbuilder:fast/un/ramp/r1_ov0"}
execute positioned ~ ~14 ~15 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~15 ~15 redstone_block
fill ~ ~14 ~15 ~ ~15 ~15 air
setblock ~ ~14 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-14,posZ:-15,integrity:0.0001f,name:"bastionbuilder:fast/un/ramp/r1_ov1"}
execute positioned ~ ~14 ~15 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~15 ~15 redstone_block
fill ~ ~14 ~15 ~ ~15 ~15 air
