execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/stairs_stairs_3_4_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/stairs_stairs_3_4_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~ ~2 ~5 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:-5,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_3_4_0"}
execute positioned ~ ~2 ~5 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~3 ~5 redstone_block
fill ~ ~2 ~5 ~ ~3 ~5 air
