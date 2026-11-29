setblock ~-31 ~24 ~14 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-7,name:"bastionbuilder:fast/br/bridge"}
setblock ~-31 ~25 ~14 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-31 ~22 ~21 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-14,name:"bastionbuilder:fast/br/bridge_ba"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-31 ~23 ~21 redstone_block
setblock ~-31 ~24 ~14 structure_block{mode:"LOAD",rotation:"NONE",posX:2,posY:-3,posZ:-6,integrity:0.0001f,name:"bastionbuilder:fast/br/bridge_ov0"}
execute positioned ~-31 ~24 ~14 run function bastionbuilder:internal/fast/seed_sb
setblock ~-31 ~25 ~14 redstone_block
fill ~-31 ~24 ~14 ~-31 ~25 ~14 cracked_polished_blackstone_bricks
