setblock ~-28 ~32 ~13 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-11,posZ:-5,name:"bastionbuilder:fast/br/bridge_ar"}
setblock ~-28 ~33 ~13 redstone_block
setblock ~-31 ~24 ~14 structure_block{mode:"LOAD",rotation:"NONE",posX:2,posY:-3,posZ:-6,integrity:0.0001f,name:"bastionbuilder:fast/br/bridge_ov0"}
execute positioned ~-31 ~24 ~14 run function bastionbuilder:internal/fast/seed_sb
setblock ~-31 ~25 ~14 redstone_block
fill ~-31 ~24 ~14 ~-31 ~25 ~14 cracked_polished_blackstone_bricks
