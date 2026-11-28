execute unless score #run_floor kbt.settings matches 2 run setblock ~2 ~ ~9 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:0,posZ:-9,name:"bastionbuilder:fast/hs/p/starting_pieces_stairs_2_mirrored_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~2 ~1 ~9 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/starting_pieces_stairs_2_mirrored_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~2 ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:4,posY:0,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_stairs_2_mirrored_0"}
execute positioned ~2 ~ ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~1 ~1 redstone_block
fill ~2 ~ ~1 ~2 ~1 ~1 air
