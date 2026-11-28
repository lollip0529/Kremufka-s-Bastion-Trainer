execute unless score #run_floor kbt.settings matches 2 run setblock ~-12 ~ ~-14 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/p/stairs_stairs_1_0_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-12 ~1 ~-14 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-12 ~ ~-14 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/pb/stairs_stairs_1_0_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-12 ~1 ~-14 redstone_block
setblock ~-12 ~ ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-8,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_1_0_2"}
execute positioned ~-12 ~ ~-6 run function bastionbuilder:internal/fast/seed_sb
setblock ~-12 ~1 ~-6 redstone_block
fill ~-12 ~ ~-6 ~-12 ~1 ~-6 air
