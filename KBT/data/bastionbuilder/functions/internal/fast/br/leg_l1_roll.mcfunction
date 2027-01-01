setblock ~ ~6 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/br/leg/l1_ov0"}
execute positioned ~ ~6 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~7 ~2 redstone_block
fill ~ ~6 ~2 ~ ~7 ~2 air
setblock ~ ~6 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-2,integrity:0.0001f,name:"bastionbuilder:fast/br/leg/l1_ov1"}
execute positioned ~ ~6 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~7 ~2 redstone_block
fill ~ ~6 ~2 ~ ~7 ~2 air
