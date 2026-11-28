execute unless score #run_floor kbt.settings matches 2 run setblock ~-9 ~ ~-15 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:0,posZ:0,name:"bastionbuilder:fast/hs/p/stairs_stairs_1_1_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-9 ~1 ~-15 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-9 ~ ~-15 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:0,posZ:0,name:"bastionbuilder:fast/hs/pb/stairs_stairs_1_1_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-9 ~1 ~-15 redstone_block
setblock ~-12 ~ ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-6,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_1_1_2"}
execute positioned ~-12 ~ ~-6 run function bastionbuilder:internal/fast/seed_sb
setblock ~-12 ~1 ~-6 redstone_block
fill ~-12 ~ ~-6 ~-12 ~1 ~-6 air
