setblock ~ ~16 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-8,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/br/leg/l0_ov0"}
execute positioned ~ ~16 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~17 ~2 redstone_block
fill ~ ~16 ~2 ~ ~17 ~2 air
setblock ~ ~16 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-8,posZ:-2,integrity:0.0001f,name:"bastionbuilder:fast/br/leg/l0_ov1"}
execute positioned ~ ~16 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~17 ~2 redstone_block
fill ~ ~16 ~2 ~ ~17 ~2 air
