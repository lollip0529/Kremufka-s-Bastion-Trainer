execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/large_stables_outer_3_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/large_stables_outer_3_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~ ~3 ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_outer_3_0"}
execute positioned ~ ~3 ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~4 ~4 redstone_block
fill ~ ~3 ~4 ~ ~4 ~4 air
