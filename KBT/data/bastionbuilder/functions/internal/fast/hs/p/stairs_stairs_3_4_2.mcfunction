execute unless score #run_floor kbt.settings matches 2 run setblock ~-9 ~ ~-14 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/p/stairs_stairs_3_4_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-9 ~1 ~-14 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-9 ~ ~-14 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/pb/stairs_stairs_3_4_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-9 ~1 ~-14 redstone_block
setblock ~-9 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:0,posZ:-15,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_3_4_2"}
execute positioned ~-9 ~ ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~-9 ~1 ~ redstone_block
fill ~-9 ~ ~ ~-9 ~1 ~ air
