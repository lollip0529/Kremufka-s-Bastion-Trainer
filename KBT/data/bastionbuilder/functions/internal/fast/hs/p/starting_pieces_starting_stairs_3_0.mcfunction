execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/starting_pieces_starting_stairs_3_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/starting_pieces_starting_stairs_3_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~3 ~2 ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:-3,posY:-2,posZ:-10,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_starting_stairs_3_0"}
execute positioned ~3 ~2 ~10 run function bastionbuilder:internal/fast/seed_sb
setblock ~3 ~3 ~10 redstone_block
fill ~3 ~2 ~10 ~3 ~3 ~10 air
