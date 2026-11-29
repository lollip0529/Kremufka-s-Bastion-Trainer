execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/starting_pieces_starting_stairs_0_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/starting_pieces_starting_stairs_0_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~1 ~2 ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-2,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_starting_stairs_0_0"}
execute positioned ~1 ~2 ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~3 ~1 redstone_block
fill ~1 ~2 ~1 ~1 ~3 ~1 air
