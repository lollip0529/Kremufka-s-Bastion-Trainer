execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/stairs_stairs_2_1_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/stairs_stairs_2_1_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~1 ~ ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_2_1_0"}
execute positioned ~1 ~ ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~1 ~4 redstone_block
fill ~1 ~ ~4 ~1 ~1 ~4 air
