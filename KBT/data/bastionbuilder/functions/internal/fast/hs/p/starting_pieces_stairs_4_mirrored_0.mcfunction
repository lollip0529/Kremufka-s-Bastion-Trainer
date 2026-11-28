execute unless score #run_floor kbt.settings matches 2 run setblock ~5 ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:-5,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/p/starting_pieces_stairs_4_mirrored_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~5 ~1 ~1 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/starting_pieces_stairs_4_mirrored_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~4 ~ ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:-3,posY:0,posZ:-10,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_stairs_4_mirrored_0"}
execute positioned ~4 ~ ~10 run function bastionbuilder:internal/fast/seed_sb
setblock ~4 ~1 ~10 redstone_block
fill ~4 ~ ~10 ~4 ~1 ~10 air
