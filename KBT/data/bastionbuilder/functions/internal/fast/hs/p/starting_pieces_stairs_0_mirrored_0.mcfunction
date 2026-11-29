execute unless score #run_floor kbt.settings matches 2 run setblock ~2 ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/p/starting_pieces_stairs_0_mirrored_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~2 ~1 ~1 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/starting_pieces_stairs_0_mirrored_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~2 ~ ~9 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-8,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_stairs_0_mirrored_0"}
execute positioned ~2 ~ ~9 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~1 ~9 redstone_block
fill ~2 ~ ~9 ~2 ~1 ~9 air
