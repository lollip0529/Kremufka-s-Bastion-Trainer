execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/stairs_stairs_1_0_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/stairs_stairs_1_0_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~ ~1 ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-7,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_1_0_0"}
execute positioned ~ ~1 ~7 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~7 redstone_block
fill ~ ~1 ~7 ~ ~2 ~7 air
